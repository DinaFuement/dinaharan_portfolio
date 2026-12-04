// Vercel serverless function: POST /api/contact
//
// 1. validates the message
// 2. saves it to Firestore            (Firebase Admin SDK, free Spark plan)
// 3. emails YOU the message           (Gmail + app password)
// 4. emails the VISITOR a thank-you   (Gmail)
// 5. pushes a notification to YOUR phone (ntfy.sh, free)
//
// All secrets come from Vercel environment variables (see FIREBASE_SETUP.md).
// Nothing secret is ever shipped inside the Flutter app.

const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

const LIMITS = { name: 80, email: 120, message: 2000 };
const EMAIL_RE = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;

// ── helpers ────────────────────────────────────────────────────────────────

const clean = (v) => (typeof v === 'string' ? v.trim() : '');
const oneLine = (s) => s.replace(/[\r\n]+/g, ' ');
const escapeHtml = (s) =>
  s.replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
// HTTP header values must be plain ASCII.
const asciiOnly = (s) => s.replace(/[^\x20-\x7E]/g, '');

function db() {
  if (!admin.apps.length) {
    const raw = process.env.FIREBASE_SERVICE_ACCOUNT;
    if (!raw) throw new Error('FIREBASE_SERVICE_ACCOUNT is not set');
    // Accept either the raw JSON or a base64 copy of it.
    const json = raw.trim().startsWith('{') ? raw : Buffer.from(raw, 'base64').toString('utf8');
    admin.initializeApp({ credential: admin.credential.cert(JSON.parse(json)) });
  }
  return admin.firestore();
}

function mailer() {
  const user = process.env.GMAIL_USER;
  const pass = process.env.GMAIL_APP_PASSWORD;
  if (!user || !pass) throw new Error('GMAIL_USER / GMAIL_APP_PASSWORD not set');
  return { user, transport: nodemailer.createTransport({ service: 'gmail', auth: { user, pass } }) };
}

// Best-effort limiter (per warm server instance): 5 messages / 10 min per IP.
const hits = new Map();
function tooMany(ip) {
  const now = Date.now();
  const recent = (hits.get(ip) || []).filter((t) => now - t < 10 * 60 * 1000);
  recent.push(now);
  hits.set(ip, recent);
  if (hits.size > 500) hits.clear();
  return recent.length > 5;
}

// ── the three side effects ─────────────────────────────────────────────────

async function saveToFirestore(m, meta) {
  const ref = await db().collection('contact_messages').add({
    name: m.name,
    email: m.email,
    message: m.message,
    platform: meta.platform,
    status: 'new',
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
  });
  return ref.id;
}

async function sendEmails(m) {
  const { user, transport } = mailer();
  const owner = process.env.OWNER_EMAIL || user;
  const subjectName = oneLine(m.name).slice(0, 60);

  // 1) to you
  await transport.sendMail({
    from: `"Portfolio" <${user}>`,
    to: owner,
    replyTo: `"${subjectName.replace(/"/g, '')}" <${m.email}>`,
    subject: `New portfolio message from ${subjectName}`,
    text: `${m.message}\n\n— ${m.name}\n${m.email}`,
    html:
      `<p><b>${escapeHtml(m.name)}</b> (<a href="mailto:${escapeHtml(m.email)}">${escapeHtml(m.email)}</a>) wrote:</p>` +
      `<blockquote style="margin:0;padding:8px 14px;border-left:3px solid #0E7490;white-space:pre-wrap">${escapeHtml(m.message)}</blockquote>` +
      `<p style="color:#666;font-size:12px">Hit reply to answer them directly.</p>`,
  });

  // 2) to the visitor
  const ownerName = process.env.OWNER_NAME || 'Dinaharan';
  await transport.sendMail({
    from: `"${ownerName}" <${user}>`,
    to: m.email,
    replyTo: owner,
    subject: `Thanks for your message, ${oneLine(m.name).split(' ')[0]}`,
    text:
      `Hi ${m.name},\n\nThanks for getting in touch. I've received your message and will reply soon.\n\n` +
      `Your message:\n${m.message}\n\n— ${ownerName}`,
    html:
      `<p>Hi ${escapeHtml(m.name)},</p><p>Thanks for getting in touch. I've received your message and will reply soon.</p>` +
      `<p style="color:#666">Your message:</p>` +
      `<blockquote style="margin:0;padding:8px 14px;border-left:3px solid #ccc;white-space:pre-wrap">${escapeHtml(m.message)}</blockquote>` +
      `<p>— ${escapeHtml(ownerName)}</p>`,
  });
}

async function pushToPhone(m) {
  const topic = process.env.NTFY_TOPIC;
  if (!topic) throw new Error('NTFY_TOPIC not set');
  const preview = m.message.length > 180 ? `${m.message.slice(0, 180)}…` : m.message;
  const res = await fetch(`https://ntfy.sh/${encodeURIComponent(topic)}`, {
    method: 'POST',
    headers: {
      Title: asciiOnly(`Portfolio: ${oneLine(m.name)}`).slice(0, 80) || 'Portfolio message',
      Priority: 'high',
      Tags: 'incoming_envelope',
      'Content-Type': 'text/plain; charset=utf-8',
    },
    body: `${oneLine(m.email)}\n${preview}`,
  });
  if (!res.ok) throw new Error(`ntfy responded ${res.status}`);
}

// ── handler ────────────────────────────────────────────────────────────────

module.exports = async function handler(req, res) {
  res.setHeader('Cache-Control', 'no-store');
  if (req.method !== 'POST') {
    res.setHeader('Allow', 'POST');
    return res.status(405).json({ ok: false, error: 'method_not_allowed' });
  }

  let body = req.body;
  if (typeof body === 'string') {
    try { body = JSON.parse(body); } catch { body = {}; }
  }
  body = body || {};

  // Honeypot: real users never fill this. Pretend success so bots move on.
  if (clean(body.website)) return res.status(200).json({ ok: true });

  const m = { name: clean(body.name), email: clean(body.email).toLowerCase(), message: clean(body.message) };
  if (!m.name || m.name.length > LIMITS.name) return res.status(400).json({ ok: false, error: 'invalid_name' });
  if (!EMAIL_RE.test(m.email) || m.email.length > LIMITS.email) return res.status(400).json({ ok: false, error: 'invalid_email' });
  if (m.message.length < 10 || m.message.length > LIMITS.message) return res.status(400).json({ ok: false, error: 'invalid_message' });

  const ip = (req.headers['x-forwarded-for'] || '').split(',')[0].trim() || 'unknown';
  if (tooMany(ip)) return res.status(429).json({ ok: false, error: 'too_many_requests' });

  const platform = clean(body.platform).slice(0, 20) || 'unknown';

  // Run everything; one failing service must not lose the message.
  const [saved, mailed, pushed] = await Promise.allSettled([
    saveToFirestore(m, { platform }),
    sendEmails(m),
    pushToPhone(m),
  ]);

  [['firestore', saved], ['email', mailed], ['push', pushed]].forEach(([name, r]) => {
    if (r.status === 'rejected') console.error(`[contact] ${name} failed:`, r.reason && r.reason.message);
  });

  // Success if you will actually see the message somewhere.
  const delivered = saved.status === 'fulfilled' || mailed.status === 'fulfilled' || pushed.status === 'fulfilled';
  if (!delivered) return res.status(502).json({ ok: false, error: 'delivery_failed' });

  return res.status(200).json({ ok: true });
};
