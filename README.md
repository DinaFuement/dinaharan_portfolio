# Dinaharan Fuement P · Portfolio

Personal portfolio built with Flutter for web and mobile. Every project has its own detail page, and the contact form saves each message to Firebase and notifies me by email and push.

## Features
- Responsive layout for phone, tablet and desktop, with light and dark themes
- Home page: intro, selected work, about, experience and education, contact
- A detail page for every project: overview, role, key features, tech stack and a scrollable screenshot gallery that opens full screen
- Contact form that stores each message in Firestore, emails me, sends the visitor an auto-reply and pushes a notification to my devices
- Free to run: Firebase Spark plan, Gmail and Vercel Hobby

## Tech
Flutter (Material 3), go_router, google_fonts, url_launcher, http, Firebase (Firestore and Cloud Messaging), a Vercel serverless function (Node.js) and Nodemailer.

## Project structure
```
lib/
  core/
    constants/   app_strings, app_icons, app_images, app_links, app_colors
    data/        projects list, contact repository
    models/      Project model
    theme/ utils/ widgets/
  features/home/ and project pages
api/contact.js   serverless function for the contact form
owner_app/       small Flutter app that receives push notifications
scripts/         local API server and Firebase check
```
All text, icons, images, links and colours live in the `constants` files, not inside the widgets.

## Run the app
Needs Flutter 3.27 or newer.
```bash
flutter pub get
flutter run -d chrome      # web
flutter run                # phone or emulator
```
Without a backend, the contact form falls back to opening the visitor's mail app.

## Run the contact form locally
1. Follow `FIREBASE_SETUP.md` to create the Firebase project and fill in `.env` from `.env.example`.
2. Start the local API and the app:
```bash
npm install
node --env-file=.env scripts/dev-api.js
flutter run -d chrome --dart-define=API_BASE=http://localhost:3000
```
3. Optional check of the Firebase setup: `node --env-file=.env scripts/check-firebase.js`

Never commit `.env` or a service account key.

## Push notifications
`owner_app/` is a small Flutter app that runs on my phone or browser and shows each new contact message as a notification. Setup steps are in `owner_app/SETUP.md`.

## Deploy
The site is hosted on Vercel. `vercel.json` installs Flutter and builds the web app with `flutter build web --release`. The serverless function in `api/` runs on the same project. Set the environment variables listed in `.env.example` in the Vercel project settings.

## Contact
- Email: fuementdina@gmail.com
- LinkedIn: [linkedin.com/in/dinaharan-fuement](https://www.linkedin.com/in/dinaharan-fuement)
- GitHub: [github.com/DinaFuement](https://github.com/DinaFuement)
