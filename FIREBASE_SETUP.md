# Contact form setup (all free)

What happens when someone presses **Send**:

1. Message is saved in **Firebase Firestore** (Spark plan, free)
2. **You get an email** with the message (reply goes straight to the visitor)
3. **The visitor gets an auto-reply** confirming you received it
4. **Your phone gets a push notification** (ntfy app, free)

The Flutter app has no keys in it. It posts to `/api/contact` (a Vercel function in `api/contact.js`), which holds the secrets.

## 1. Firebase project (free Spark plan)
1. Go to https://console.firebase.google.com → **Add project** → name it `dinaharan-portfolio`. Turn Google Analytics off.
2. **Build → Firestore Database → Create database** → Production mode → pick a region near you (e.g. `asia-south1` Mumbai). Do NOT upgrade to Blaze.
3. **Project settings (gear) → Service accounts → Generate new private key**. A `.json` file downloads. Keep it private.
4. Rules: Firestore → **Rules** tab → paste the contents of `firestore.rules` → Publish. (Or `firebase deploy --only firestore:rules`.) This blocks all browser/app access; only your function can write.

## 2. Gmail app password (sends the emails)
1. Google Account → Security → turn on **2-Step Verification**.
2. https://myaccount.google.com/apppasswords → create one named `portfolio` → copy the 16 characters.

## 3. Phone push (ntfy, free, no account)
1. Install the **ntfy** app (Play Store / App Store).
2. Pick a long random private topic, e.g. `df-portfolio-7f3k29xq81`, and subscribe to it in the app.
   Anyone who knows the topic can read it, so keep it random.

## 4. Vercel environment variables
Vercel → project `dinaharan-portfolio` → Settings → Environment Variables (Production):

| Name | Value |
|---|---|
| `FIREBASE_SERVICE_ACCOUNT` | full contents of the downloaded JSON (or its base64) |
| `GMAIL_USER` | fuementdina@gmail.com |
| `GMAIL_APP_PASSWORD` | the 16-character password |
| `OWNER_EMAIL` | where you want notifications |
| `OWNER_NAME` | Dinaharan |
| `NTFY_TOPIC` | your random topic |

## 5. Test (after you publish)
Send a message from the live site. Check Firestore → `contact_messages`, your inbox, the visitor inbox, and your phone.
If one part fails the others still work; see Vercel → Logs (`[contact] ... failed`).

## Notes
- Locally (`flutter run -d chrome`) there is no `/api`, so the form falls back to opening the mail app. That is expected.
- Mobile builds need `AppLinks.siteUrl` set to your live URL (e.g. `https://dinaharan-portfolio.vercel.app`).
- Nothing is published to Vercel yet. Add the variables when you are ready to go live.
- Gmail free limit is ~500 emails/day, far more than needed.

## Run everything locally (before publishing)

1. `flutter pub get` and `npm install`
2. `cp .env.example .env` and fill the values from steps 1-3 above
   (for `FIREBASE_SERVICE_ACCOUNT` paste the JSON on ONE line, or base64 it: `base64 -w0 key.json`)
3. Terminal 1, local API: `node --env-file=.env scripts/dev-api.js`
   (needs Node 20.6+; it listens on http://localhost:3000)
4. Terminal 2, Flutter:
   - Chrome: `flutter run -d chrome --dart-define=API_BASE=http://localhost:3000`
   - Android emulator: `flutter run --dart-define=API_BASE=http://10.0.2.2:3000`
   - iOS simulator: `flutter run --dart-define=API_BASE=http://localhost:3000`
   - Real phone: use your PC's LAN IP, e.g. `http://192.168.1.5:3000`
5. Send a message in the Contact form. The API terminal prints any `[contact] ... failed` line.
   Check Firestore, your inbox, the visitor inbox and the ntfy app.
Without `API_BASE` the form just falls back to the mail app.
