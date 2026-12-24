/// Every piece of text on the site lives here.
/// Edit wording in this file only. Widgets never hardcode strings.
abstract final class AppStrings {
  // ── App / SEO ────────────────────────────────────────────────────────────
  static const appTitle = 'Dinaharan Fuement P';

  // ── Profile ──────────────────────────────────────────────────────────────
  static const name = 'Dinaharan Fuement P';
  static const firstName = 'Dinaharan';
  static const initials = 'DF';
  static const role = 'Flutter Developer';
  static const location = 'Chennai, India';
  static const timezone = 'IST (UTC+5:30)';

  // ── Nav ──────────────────────────────────────────────────────────────────
  static const navWork = 'Work';
  static const navAbout = 'About';
  static const navExperience = 'Experience';
  static const navContact = 'Contact';
  static const navResume = 'Resume';
  static const navMenu = 'Menu';
  static const close = 'Close';
  static const back = 'Back';
  static const shortName = 'Dinaharan F.';
  static const drawerContact = 'Get in touch';
  static const scrollLeft = 'Previous';
  static const scrollRight = 'Next';
  static const lightMode = 'Light mode';
  static const darkMode = 'Dark mode';

  // ── Hero ─────────────────────────────────────────────────────────────────
  static const heroHello = "Hi, I'm Dinaharan.";
  static const heroLine = 'I build Flutter apps that people use every day.';
  static const heroIntro =
      "I'm a Flutter developer in Chennai with a little over three years of experience. "
      'Most of my work is mobile apps written with Clean Architecture and BLoC, plus some React on the web. '
      'Right now I work on the Hallmark Caregiver app at Dynamic Biz Software Solution. '
      'It is live on Google Play and the App Store.';
  static const heroNowLabel = 'Currently';
  static const heroNow =
      'Working on actionable shift-reminder notifications for Hallmark, on Android and iOS.';
  static const heroCtaWork = 'See my work';
  static const heroCtaContact = 'Get in touch';

  // ── Section titles ───────────────────────────────────────────────────────
  static const workTitle = 'Selected work';
  static const workSubtitle =
      'Apps I have built at work and on my own. Click any project to see screenshots and what I did on it.';
  static const aboutTitle = 'About';
  static const experienceTitle = 'Experience';
  static const educationTitle = 'Education';
  static const contactTitle = 'Say hello';

  // ── Work cards ───────────────────────────────────────────────────────────
  static const featured = 'Featured';
  static const live = 'Live';
  static const viewProject = 'View project';
  static const screenshotsCount = 'screenshots';

  // ── About ────────────────────────────────────────────────────────────────
  static const aboutP1 =
      'I started out with front-end work (HTML, CSS, jQuery, React) and moved to Flutter because I liked '
      'shipping one codebase to both Android and iOS. Since 2022 I have built mobile apps for healthcare, '
      'HR, storage and education, and a few React web apps along the way.';
  static const aboutP2 =
      'Day to day I work across the whole feature: API data source, repository, BLoC and UI. '
      'I write unit and widget tests for every new feature, watch Crashlytics for problems, '
      'and when the backend misbehaves I write up a clear bug report and ship a safe workaround on mobile.';
  static const aboutP3 =
      'I use AI tools like Claude, GPT, Gemini and Copilot as part of my workflow, mostly to explore '
      'options and speed up the boring parts. The decisions and the debugging stay with me.';
  static const aboutStackTitle = 'What I work with';

  static const stackMobileTitle = 'Mobile';
  static const stackMobile = [
    'Flutter & Dart',
    'BLoC',
    'Clean Architecture',
    'go_router',
    'REST APIs',
  ];
  static const stackFirebaseTitle = 'Firebase & release';
  static const stackFirebase = [
    'Firebase',
    'FCM & local notifications',
    'Crashlytics',
    'Play Store & App Store releases',
  ];
  static const stackWebTitle = 'Web';
  static const stackWeb = [
    'React JS',
    'JavaScript & TypeScript',
    'HTML & CSS',
  ];
  static const stackToolsTitle = 'Tools & process';
  static const stackTools = [
    'Unit & widget testing',
    'Azure DevOps',
    'Git & GitHub',
    'Agile',
    'Azure WAF / CSP basics',
  ];

  // ── Experience ───────────────────────────────────────────────────────────
  static const job1Period = 'Aug 2024 – Present';
  static const job1Role = 'Flutter Developer';
  static const job1Company = 'Dynamic Biz Software Solution, Chennai';
  static const job1Points = [
    'Develop the Hallmark Caregiver app (Flutter, Clean Architecture, BLoC, Firebase, REST APIs) and release the Android and iOS builds.',
    'Replaced hardcoded terms and conditions with API-driven HTML, and added W2/1099 logic that does not break existing profiles.',
    'Built actionable push notifications with FCM and flutter_local_notifications.',
    'Write unit and widget tests for each feature; use Crashlytics for weekly stability reports.',
  ];

  static const job2Period = 'Jul 2022 – Jul 2024';
  static const job2Role = 'Flutter & Front-end Developer';
  static const job2Company = 'Gowebez, Chennai';
  static const job2Points = [
    'Built Flutter apps including StorageMaster, Medrxez, Mercu HR and Study Hub.',
    'Built React JS web apps such as Inflow Care.',
  ];

  // ── Education ────────────────────────────────────────────────────────────
  static const edu1Title = 'B.E. Electronics & Communication Engineering';
  static const edu1Period = '2018 – 2022';
  static const edu1Meta = 'Paavai Engineering College, Namakkal';
  static const edu2Title =
      'Front End Development (HTML, CSS, jQuery, React JS)';
  static const edu2Meta = 'Great Learning Academy · Certificate';
  static const edu3Title = 'Flutter UI Bootcamp';
  static const edu3Meta = 'Great Learning Academy · Certificate';

  // ── Contact ──────────────────────────────────────────────────────────────
  static const contactIntro =
      "If you're hiring for a Flutter or React role, or have an app you want built, I'd like to hear about it. "
      'Email is the quickest way to reach me.';
  static const contactEmail = 'Email';
  static const contactPhone = 'Phone';
  static const contactWhatsapp = 'WhatsApp';
  static const contactLinkedin = 'LinkedIn';
  static const contactGithub = 'GitHub';
  static const contactLocation = 'Based in';
  static const linkedinHandle = 'in/dinaharan-fuement';
  static const githubHandle = 'DinaFuement';
  static const copied = 'Copied to clipboard';
  static const copy = 'Copy';
  static const couldNotOpen = 'Could not open the link';
  static const resumeOnWebsite =
      'The resume will be available once the website is live.';

  // Form
  static const formTitle = 'Or send a quick message';
  static const formName = 'Your name';
  static const formEmail = 'Your email';
  static const formMessage = 'Message';
  static const formNameHint = 'Dina';
  static const formEmailHint = 'dina@company.com';
  static const formMessageHint = 'Tell me about the role or project';
  static const formSend = 'Send';
  static const formNameError = 'Please add your name';
  static const formEmailError = 'That email doesn\'t look right';
  static const formMessageError = 'A few more words, please (10+ characters)';
  static const formSubjectPrefix = 'Portfolio message from';
  static const formSending = 'Sending…';
  static const formThanks =
      'Thanks! Your message is in. A confirmation is on its way to your inbox.';
  static const formFallback =
      'Couldn\'t reach the server, so your mail app was opened instead. Just press send..';
  static const formOpened =
      'Your mail app should be open with the message ready. Just press send.';

  // ── Footer ───────────────────────────────────────────────────────────────
  static const footerBuilt = 'Designed and built by me, in Flutter.';
  static const backToTop = 'Back to top';

  // ── Project page ─────────────────────────────────────────────────────────
  static const allProjects = 'All projects';
  static const metaRole = 'Role';
  static const metaWhen = 'When';
  static const metaPlatform = 'Platform';
  static const metaType = 'Type';
  static const overview = 'Overview';
  static const whatIDid = 'What I did';
  static const keyFeatures = 'Key features';
  static const builtWith = 'Built with';
  static const screenshots = 'Screenshots';
  static const tapToEnlarge = 'Tap a screenshot to view it larger.';
  static const demoNotice = 'Demo images. Real screenshots coming soon.';
  static const nextProject = 'Next project';
  static const openPlayStore = 'Google Play';
  static const openAppStore = 'App Store';
  static const openRepo = 'Source code';
  static const notFoundTitle = 'Project not found';
  static const notFoundBody = "That page doesn't exist. Here's the way back.";
  static const goHome = 'Back to home';

  // ═════════════════════════════════════════════════════════════════════════
  // PROJECT CONTENT
  // ═════════════════════════════════════════════════════════════════════════

  // Hallmark Caregiver
  static const hallmarkTitle = 'Hallmark Caregiver App';
  static const hallmarkType = 'Caregiver management';
  static const hallmarkSummary =
      'A caregiver management app for registration, shifts and daily work. It is live on Google Play and the App Store with 1.5k+ active users.';
  static const hallmarkRole = 'Flutter Developer';
  static const hallmarkWhen = '2024 – Present';
  static const hallmarkPlatform = 'Android & iOS';
  static const hallmarkOverview =
      'Hallmark is what I work on every day at Dynamic Biz. Caregivers use it to register, accept the terms that match '
      'their tax classification, request open shifts and confirm upcoming visits. The app follows Clean Architecture with '
      'BLoC. A feature goes data source → repository → BLoC → UI, which keeps it testable and makes the next feature easier.';
  static const hallmarkDid = [
    'Built and maintain features end to end, from the API layer to the UI.',
    'Released the Android and iOS builds to Google Play and the App Store.',
    'Tracked down multi-layer bugs, like a validator, BLoC and summary widget all disagreeing about required fields.',
    'Wrote bug reports for the API team when the backend failed, and shipped safe mobile-side workarounds.',
  ];
  static const hallmarkF1Title = 'Terms & conditions from the API';
  static const hallmarkF1Body =
      'Replaced hardcoded RichText terms with HTML fetched from a metadata endpoint, matched to the right template for each caregiver and rendered with flutter_html.';
  static const hallmarkF2Title = 'W2 and 1099 registration';
  static const hallmarkF2Body =
      'W2-only fields are required only for W2 caregivers. Validation stays backward compatible, so existing profiles are never blocked by new required fields.';
  static const hallmarkF3Title = 'Actionable shift reminders';
  static const hallmarkF3Body =
      'Push notifications with a Confirm button on Android and iOS, built with FCM and flutter_local_notifications.';
  static const hallmarkF4Title = 'Per-item loading on open shifts';
  static const hallmarkF4Body =
      'Fixed a bug where requesting one shift showed a spinner on every card. The state now tracks the requested shift id, and each card listens to only its own slice.';
  static const hallmarkTech = [
    'Flutter',
    'Dart',
    'BLoC',
    'Clean Architecture',
    'go_router',
    'REST APIs',
    'flutter_html',
    'Firebase',
    'FCM',
    'Crashlytics',
    'Azure DevOps',
  ];
  static const hallmarkShots = [
    'Open shifts',
    'Registration',
    'Terms & conditions',
    'Shift reminder',
  ];

  // Gold Price Alert Agent
  static const goldTitle = 'Gold Price Alert Agent';
  static const goldType = 'Automation / AI agent';
  static const goldSummary =
      'An agent that runs on a GitHub schedule and emails me a gold report three times a day, with the price, the view for the next day and a likely price range to plan buying or selling.';
  static const goldRole = 'Solo project';
  static const goldWhen = '2026';
  static const goldPlatform = 'GitHub Actions';
  static const goldOverview =
      'I built this so I do not have to check the gold price by hand. '
      'Three times a day, at 10:30 AM, 10:00 PM and 11:45 PM, a report lands in my inbox. '
      'It shows the India (MCX) and US (COMEX) price, whether the price looks set to go up, down or sideways, how many rupees it moved, and a likely range for the next day. '
      'I use it to decide when to buy or sell. It runs on GitHub on a schedule, so there is no server to look after.';
  static const goldDid = [
    'Set up three scheduled runs on GitHub: 10:30 AM, 10:00 PM and 11:45 PM.',
    'Wrote the price tracking and the up, down or sideways view.',
    'Built the email report with rupee change, likely price range and shop total with making and GST.',
    'Added a warning in the email when a run is sent late, and an estimate when the retail rate cannot be read.',
  ];
  static const goldTech = [
    'AI agent',
    'GitHub Actions',
    'Scheduled jobs',
    'Email'
  ];

  // Gold: schedule and features (shown in "Key features")

  static const goldShots = [
    'Morning: view for today',
    'Evening: view for tomorrow',
    'Final close: next trading day',
    'Jeweller rate with making and GST',
  ];
  static const goldFeat1Title = 'Three reports a day';
  static const goldFeat1Body =
      'Emails go out at 10:30 AM, 10:00 PM and 11:45 PM. Each one says which email it is (1 of 3, 2 of 3, 3 of 3) and when the next one is due.';
  static const goldFeat2Title = 'Clear view: up, down or sideways';
  static const goldFeat2Body =
      'A one-word view with plain advice for buying and selling. It is based on the last COMEX move, the last 5 sessions and the 5-day average.';
  static const goldFeat3Title = 'Rupee change in plain numbers';
  static const goldFeat3Body =
      'How much the price moved, in rupees, for 1 gram and 8 gram in 24K and 22K, plus the typical daily swing from the last 10 sessions.';
  static const goldFeat4Title = 'Likely price range';
  static const goldFeat4Body =
      'A range for tomorrow or the next trading day: the last price plus or minus a typical daily move of about 2.2%. It shows the size of a move, not a forecast.';
  static const goldFeat5Title = 'India and US prices together';
  static const goldFeat5Body =
      'Latest MCX gold price from India and COMEX gold from the US, with previous close, change and day range.';
  static const goldFeat6Title = 'Shop total with making and GST';
  static const goldFeat6Body =
      'The jeweller rate for 8 gram with 12% making and 3% GST. If the retail rate cannot be read, the email says so and uses an estimate from MCX.';
  static const goldFeat7Title = 'Late-run warning';
  static const goldFeat7Body =
      'If GitHub runs a report late, the email shows the slot time and how late it was sent, so the owner is never misled.';
  static const goldFeat8Title = 'Honest by design';
  static const goldFeat8Body =
      'Every email states it is a momentum-based indicator, not financial advice, and links to the CME, MCX and Goodreturns pages to check.';

  // ShopLedger
  static const shopTitle = 'ShopLedger';
  static const shopType = 'Billing & project management';
  static const shopSummary =
      "A billing and project management app I built for a friend's local shop. It is in daily use, with billing records stored in Firebase.";
  static const shopRole = 'Solo project';
  static const shopWhen = '2026';
  static const shopPlatform = 'Flutter app';
  static const shopOverview =
      'The shop was tracking bills and work on paper. I built a simple Flutter app to create bills, keep them in Firebase '
      'and manage ongoing projects in one place. It is used at the shop every day.';
  static const shopDid = [
    'Designed and built the whole app on my own.',
    'Stored billing details in Firebase so nothing lives only on one phone.',
    'Kept the UI simple enough for non-technical staff.',
  ];
  static const shopTech = ['Flutter', 'Dart', 'Firebase'];
  static const shopShots = ['New bill', 'Bills', 'Projects', 'Bill details'];

  // Inflow Care (TODO(HI): add details)

  static const inflowTitle = 'Inflow Care';
  static const inflowType = 'Web application';
  static const inflowSummary =
      'A care-management web app built with React JS while I was at Gowebez. It brings leads, referrals, tasks, appointments and reports into one place.';
  static const inflowWhen = '2022 – 2024';
  static const inflowPlatform = 'Web';
  static const inflowOverview =
      'Inflow Care is a web application for care agencies to manage the people and work around their business. '
      'A staff member sees a calendar of follow-ups, appointments, tasks and events in one view. '
      'Leads and referrals are tracked in lists with counts for open, overdue and due-today follow-ups, and saved views such as lead status, follow-up date and kanban. '
      'Reports can be built for leads, referrals, staff, accounts, contacts and campaigns, and sent by email on a schedule. '
      'I built it with React JS during my time at Gowebez.';
  static const inflowTech = ['React JS', 'JavaScript', 'HTML', 'CSS'];
  static const inflowShots = [
    'Calendar: follow-ups, appointments and tasks',
    'Leads: counts, saved views and filters',
    'Reports: build and email reports',
  ];

  // StorageMaster (TODO(HI): add details)
  static const storageTitle = 'StorageMaster';
  static const storageType = 'Mobile app';
  static const storageSummary = 'A Flutter mobile app I built at Gowebez.';
  static const storageOverview =
      'One of the Flutter apps from my time at Gowebez. A fuller write-up and real screenshots are coming soon.';

  // Medrxez (TODO(HI): add details)
  static const medrxezTitle = 'Medrxez';
  static const medrxezType = 'Mobile app';
  static const medrxezSummary = 'A Flutter mobile app I built at Gowebez.';
  static const medrxezOverview =
      'One of the Flutter apps from my time at Gowebez. A fuller write-up and real screenshots are coming soon.';

  // Mercu HR (TODO(HI): add details)
  static const mercuTitle = 'Mercu HR';
  static const mercuType = 'HR app';
  static const mercuSummary =
      'An HR mobile app I built with Flutter at Gowebez.';
  static const mercuOverview =
      'One of the Flutter apps from my time at Gowebez. A fuller write-up and real screenshots are coming soon.';

  // Study Hub (TODO(HI): add details)
  static const studyTitle = 'Study Hub';
  static const studyType = 'Learning app';
  static const studySummary = 'A learning app I built with Flutter at Gowebez.';
  static const studyOverview =
      'One of the Flutter apps from my time at Gowebez. A fuller write-up and real screenshots are coming soon.';

  // Shared for the Gowebez Flutter apps
  static const gowebezWhen = '2022 – 2024';
  static const gowebezRole = 'Flutter Developer';
  static const mobilePlatform = 'Android & iOS';
  static const flutterTech = ['Flutter', 'Dart'];
  static const genericShots = ['Screen 1', 'Screen 2', 'Screen 3'];
}
