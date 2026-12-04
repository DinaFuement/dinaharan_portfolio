# Dinaharan Fuement P · Portfolio (Flutter)

Responsive portfolio for web and mobile, with a detail page for every project.
Needs Flutter 3.27 or newer.

## Pages
- `/` Home: intro, selected work, about, experience & education, contact
- `/projects/<slug>` One page per project: summary, role/when/platform, a scrollable screenshot gallery (tap to open full screen), overview, what I did, key features, tech, next project

## Where things live (edit these, not the widgets)
```
lib/core/constants/
  app_strings.dart   ← ALL text, including every project's content
  app_icons.dart     ← all icons
  app_images.dart    ← all image paths (screenshots, profile photo)
  app_links.dart     ← email, phone, LinkedIn, GitHub, store links, resume
  app_colors.dart    ← colours (light + dark)
lib/core/data/projects.dart   ← project list, built only from the constants above
lib/core/models/project.dart  ← Project model
```

## Replacing the demo screenshots
The images in `assets/images/projects/<project>/1.png … 4.png` are labelled demo placeholders.
1. Take 3–4 screenshots per project.
2. Save them with the **same file names** (overwrite 1.png, 2.png …). Any size works: they are shown with `BoxFit.contain` inside a fixed-ratio box, so tall reel-style phone shots and wide web shots never get cropped.
   - Phone apps use a 9:16 frame (1080×1920 is ideal).
   - Web/agent projects (Inflow Care, Gold Alert) use a 16:10 frame (1600×1000 is ideal).
3. In `projects.dart`, add `demoImages: false` to that project so the "Demo images" note disappears.
4. To change the captions under each screenshot, edit the `...Shots` lists in `app_strings.dart`.

To add a 4th image to a 3-image project, drop in `4.png`, then add the path in `app_images.dart` and a caption in `app_strings.dart`.

To regenerate the placeholders: `python3 scripts/make_demo_images.py assets/images/projects`

## Other things to fill in
- `web/resume.pdf`: your resume (served at `/resume.pdf`)
- `AppLinks.hallmarkAppStore`: App Store link (the button appears automatically)
- `AppImages.profile`: set to `'assets/images/profile.jpg'` after adding your photo
- The Inflow Care, StorageMaster, Medrxez, Mercu HR and Study Hub text in `app_strings.dart` (marked `TODO(HI)`)

## Run
```bash
flutter pub get
flutter run -d chrome     # web
flutter run               # phone
flutter test
```

## Publish to Vercel (when you're ready)
A Vercel project named `dinaharan-portfolio` already exists on your account, empty, with nothing deployed.

**Option A, GitHub (auto-deploys on push):** push this folder to a GitHub repo, then in Vercel open the `dinaharan-portfolio` project → Settings → Git → connect the repo. `vercel.json` installs Flutter and runs `flutter build web --release` for you.

**Option B, from your PC:**
```bash
flutter build web --release
cd build/web
npx vercel --prod
```

After the first deploy: Vercel → Project → Settings → Deployment Protection → turn **Vercel Authentication off**, otherwise visitors to the `.vercel.app` link get asked to log in.



To run the notification ----------------------------------------------------

npm install
node --env-file=.env scripts/dev-api.js

flutter run -d chrome --dart-define=API_BASE=http://localhost:3000