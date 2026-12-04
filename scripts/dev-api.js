// Local test server for api/contact.js (no Vercel needed).
// Run:  node --env-file=.env scripts/dev-api.js
const http = require('http');
const handler = require('../api/contact.js');

http.createServer((req, res) => {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
  res.setHeader('Access-Control-Allow-Methods', 'POST, OPTIONS');
  if (req.method === 'OPTIONS') { res.statusCode = 204; return res.end(); }
  if (req.url.split('?')[0] !== '/api/contact') { res.statusCode = 404; return res.end(); }

  let raw = '';
  req.on('data', (c) => (raw += c));
  req.on('end', () => {
    try { req.body = JSON.parse(raw || '{}'); } catch { req.body = {}; }
    // Tiny shim so the Vercel-style res.status().json() works.
    res.status = (code) => { res.statusCode = code; return res; };
    res.json = (obj) => { res.setHeader('Content-Type', 'application/json'); res.end(JSON.stringify(obj)); };
    handler(req, res).catch((e) => { console.error(e); res.status(500).json({ ok: false }); });
  });
}).listen(3000, () => console.log('Local API on http://localhost:3000/api/contact'));
