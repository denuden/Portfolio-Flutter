/// Still image shown for a gallery video: as its thumbnail, and in the player
/// while the video loads. Key is the video asset path.
const videoPosters = {
  'assets/personal/denuspend/demo.mp4': 'assets/personal/denuspend/budget.png',
  // First frame of the video itself, so the thumbnail matches what plays.
  'assets/capstone/scheducator/demo.mp4':
      'assets/capstone/scheducator/demo-poster.png',
};

const personalProjects = [
  (
    title: "Scheducator (Flutter Desktop)",
    summary:
        "The class schedule designer that New Cabalan National High School uses to plan its timetables. It began as my 2023 capstone in Angular. I rebuilt it in Flutter as an offline Windows app with no server needed, and its data moves to a new PC with one backup file.",
    details:
        "A class-scheduling app for the junior high of New Cabalan National High School (Grades 7–10), with as many sections per grade as the school needs. Admins build each section's week by drag and drop, and the app never lets a teacher be booked in two overlapping classes, across every section and grade. It began as my 2023 capstone, an Ionic and Angular app with a Laravel and MySQL backend, presented at IRCITE 2023. In December 2026 I rebuilt it as an offline Windows app in Flutter with Claude Code, using my spec-first flow: requirements I approved, tests before code, and my own code and UI review agents checking every change before I merged it. Data stays in a local SQLite database, schedules export to PDF and Excel, teachers can be imported from an Excel template, one file moves everything to a new PC, and GitHub Actions tests and builds the installer.",
    cardSkills: ['FLUTTER', 'CUBIT (BLOC)', 'OFFLINE · SQLITE', 'PDF & EXCEL'],
    gallerySkills: [
      'FLUTTER',
      'CUBIT (BLOC)',
      'OFFLINE · SQLITE',
      'DRAG AND DROP',
      'PDF & EXCEL EXPORT',
      'EXCEL IMPORT',
      'BACKUP / RESTORE',
      'GITHUB ACTIONS CI',
      'SPEC-FIRST · CLAUDE CODE',
    ],
    images: [
      // Board first: the card preview shows the first 3, so lead with the
      // main feature and its clash check.
      'assets/personal/scheducator/06-schedule-board.webp',
      'assets/personal/scheducator/05-schedule-board-conflict.webp',
      'assets/personal/scheducator/04-overview-week-table.webp',
      'assets/personal/scheducator/03-overview.webp',
      'assets/personal/scheducator/14-teacher-dashboard.webp',
      'assets/personal/scheducator/15-my-schedule.webp',
      'assets/personal/scheducator/07-subjects.webp',
      'assets/personal/scheducator/08-curriculum.webp',
      'assets/personal/scheducator/09-registration.webp',
      'assets/personal/scheducator/10-manage-users.webp',
      'assets/personal/scheducator/11-backups.webp',
      'assets/personal/scheducator/02-logs.webp',
      'assets/personal/scheducator/12-faq.webp',
      'assets/personal/scheducator/13-settings.webp',
      'assets/personal/scheducator/16-profile.webp',
      'assets/personal/scheducator/01-login.webp',
    ],
    // The repo is private, so there is no Code button.
    codeUrl: null,
    creditLabel: null,
    creditUrl: null,
    isInUse: true,
    isWebAsset: true,
  ),

  (
    title: "DenuSpend (Compose)",
    summary:
        "Give yourself a daily allowance, log what you spend, and see where your money really goes across cash, bank, e-wallets and credit cards. Works offline and syncs with Firebase.",
    details:
        "A spending tracker in Jetpack Compose that helps stop impulse buying. Set a daily allowance per category, log what you spend, and see what's left for the day. Wallets track cash, bank, e-wallets and credit cards, with transfers between them, card statements that follow your statement day, and subscriptions and installments that post themselves. Budget shows where the money went and where you overspent, for this month, the last 6 months or any dates you pick. Sign in with email (with verification) or Google. Saves work offline and sync with Firestore, and you can delete your account and its data in the app. Built on my own Compose boilerplate: MVVM, Hilt and page-by-page loading from Firestore.",
    cardSkills: ['COMPOSE', 'HILT', 'FIRESTORE'],
    gallerySkills: [
      'KOTLIN',
      'COMPOSE',
      'HILT',
      'FIREBASE AUTH',
      'FIRESTORE',
      'OFFLINE',
      'GITHUB ACTIONS CI',
      'SPEC-FIRST · CLAUDE CODE',
    ],
    images: [
      'assets/personal/denuspend/budget.png',
      'assets/personal/denuspend/add-dashboard.png',
      'assets/personal/denuspend/add-expense.png',
      'assets/personal/denuspend/home.png',
      'assets/personal/denuspend/add-allowance.png',
      'assets/personal/denuspend/wallet.png',
      'assets/personal/denuspend/card-details.png',
      'assets/personal/denuspend/card-recurring.png',
      'assets/personal/denuspend/card-statement.png',
      'assets/personal/denuspend/budget-insights.png',
      'assets/personal/denuspend/budget-went-wrong.png',
      // Video goes last so the gallery opens on a screenshot and the video
      // only downloads when someone reaches it.
      'assets/personal/denuspend/demo.mp4',
    ],
    codeUrl: 'https://github.com/denuden/DenuSpend',
    creditLabel: null,
    creditUrl: null,
    isInUse: false,
    isWebAsset: false,
  ),

  (
    title: "DenuAnime (Flutter)",
    summary:
        "Browse top anime and voice actors, search and filter by genre, save favorites, and pick up from your recently viewed anime. Synced in real time with Firebase.",
    details:
        "An anime discovery app built in Flutter. Browse top anime, recommendations and popular voice actors, search and filter by genre, and open full details for any anime, character or person. Sign in with email or Google to save favorites and keep Recents, a history of the anime you open, both synced in real time with Firestore. A Profile page lets you change your name, photo, email or password, or delete your account and its data. Built with Cubit (Bloc) for state management, Dio for networking and Firebase Auth.",
    cardSkills: ['CUBIT (BLOC)', 'DIO', 'FIRESTORE'],
    gallerySkills: [
      'FLUTTER',
      'CUBIT (BLOC)',
      'DIO',
      'FIREBASE AUTH',
      'FIRESTORE',
      'SPEC-FIRST · CLAUDE CODE',
    ],
    images: [
      'assets/personal/denuanime/home-people-carousel.png',
      'assets/personal/denuanime/home-recommendations.png',
      'assets/personal/denuanime/home-recents.png',
      'assets/personal/denuanime/explore.png',
      'assets/personal/denuanime/explore-filter.png',
      'assets/personal/denuanime/favorites-list.png',
      'assets/personal/denuanime/favorites-grid.png',
      'assets/personal/denuanime/anime-details.png',
      'assets/personal/denuanime/character-details.png',
      'assets/personal/denuanime/person-details.png',
      'assets/personal/denuanime/landing.png',
      'assets/personal/denuanime/login.png',
    ],
    codeUrl: 'https://github.com/denuden/DenuAnime-Flutter',
    creditLabel: 'Data from Tenrai API',
    creditUrl: 'https://api.tenrai.org/documentation',
    isInUse: false,
    isWebAsset: false,
  ),
];

const workItems = [
  (
    title: "Social services super app",
    role: "· Lead · Live",
    description:
        "Staff run assistance programs and community events from one app. I built offline events (download the day's attendees, log attendance with no signal, sync later) and modernized the app with encrypted login storage and page-by-page loading.",
    skills: ['OFFLINE SYNC', 'QR', 'PRINTING'],
  ),
  (
    title: "Patient health app",
    role: "· Major contributor",
    description:
        "Patients book and reschedule consultations, check their medical records and lab results on the go, download them as PDFs, and use an AI symptom checker, in Filipino and Cebuano too.",
    skills: ['HEALTHCARE', 'PDF', 'LOCALIZATION'],
  ),
  (
    title: "Food assistance point-of-sale",
    role: "· Support · Live",
    description:
        "Beneficiaries buy food using their assistance balance. I tightened PIN-protected payments, added offline mode and balance privacy, and made sure every order prints a receipt.",
    skills: ['PAYMENTS', 'OFFLINE', 'PRINTING'],
  ),
  (
    title: "Beneficiary attendance & pre-order app",
    role: "· Lead · Live",
    description:
        "Partner merchants scan beneficiaries' QR codes to log attendance, then walk them through a step-by-step goods package pre-order. I built it from an empty project, with support for the kiosk's built-in scanner and handhelds, and background photo compression.",
    skills: ['QR', 'KIOSK SCANNER'],
  ),
  (
    title: "Crisis assistance apps",
    role: "· Lead on two apps",
    description:
        "A set of apps for releasing emergency financial aid. I led the disbursement and user apps, rebuilt the merchant app's design with an assistance request module, took over the facilitator app, and fixed capture crashes in the beneficiary app.",
    skills: ['FINANCIAL AID', 'UI/UX'],
  ),
  (
    title: "Grain retailer app",
    role: "· Lead",
    description:
        "Retailers scan a farmer's QR, pick items from a menu, print a QR receipt and pay from a wallet. I led the design and API work.",
    skills: ['QR', 'PRINTING', 'WALLET'],
  ),
  (
    title: "Farm assistance merchant POS",
    role: "· Support",
    description:
        "Merchants scan beneficiary cards and assistance packages on POS devices. I added the card scanner and package scanning, handled a full rebrand, and published builds to the Sunmi App Store.",
    skills: ['CARD SCANNER', 'SUNMI POS'],
  ),
  (
    title: "Delivery rider app",
    role: "· Overhaul",
    description:
        "Rebuilt the whole app: new design, cleaner code and API layer, and a Google Maps integration.",
    skills: ['GOOGLE MAPS'],
  ),
  (
    title: "Trader wallet app",
    role: "· Lead",
    description:
        "A digital wallet for agricultural traders. I built the wallet module, deposit requests and the API integration.",
    skills: ['WALLET', 'PAYMENTS'],
  ),
  (
    title: "Farm lending app",
    role: "· Lead",
    description:
        "The app that later grew into the farm services app. I built the loan module (applications, partial and full repayments, credit limit rules), borrower groups with invites and co-admins, and face verification screens for KYC.",
    skills: ['LENDING', 'PAYMENTS', 'KYC'],
  ),
  (
    title: "Community assistance app",
    role: "· Major contributor",
    description:
        "Members join groups, earn badges and points, and donate to causes. I built most of the points wallet, donations, groups, badges, billing and registration.",
    skills: ['WALLET', 'DONATIONS'],
  ),
  (
    title: "Citation app",
    role: "· Lead",
    description:
        "Built its full offline mode: citations with reference IDs and QR codes created with no signal, offline login and search, and CSV export and sync.",
    skills: ['OFFLINE-FIRST', 'CSV SYNC'],
  ),
  (
    title: "Clinic queue kiosk",
    role: "· Support",
    description:
        "Walk-in patients choose their services, get a printed queue ticket and rate their visit. Staff can correct a ticket with a password.",
    skills: ['KIOSK', 'TICKET PRINTING'],
  ),
  (
    title: "Field inspection apps",
    role: "· Lead on one",
    description:
        "Apps for field inspectors. I led the API integration on the first, then led a second inspection app built from the same base.",
    skills: ['API INTEGRATION'],
  ),
];

/// Contributions that aren't apps, shown as cards above the work list.
const workStats = [
  (
    label: "Releases",
    stat: "250+ releases · 30 apps",
    description:
        "Built, signed and shipped since 2023, 100+ of them to the Sunmi App Store, each with release notes for QA and the business.",
    skills: ['SUNMI APP STORE'],
  ),
  (
    label: "Team",
    stat: "4 interns trained",
    description:
        "Trained and onboarded 4 interns, wrote team guides for POS printing and kiosk scanners, added shared helpers to our boilerplate, and rebuilt our mockup app in Compose and Flutter for R&D.",
    skills: ['DOCS', 'MENTORING'],
  ),
];

const aiSteps = [
  (
    number: "01",
    title: "Spec",
    text:
        "I describe the task. Claude drafts a spec and a plan, and nothing starts until I approve them.",
  ),
  (
    number: "02",
    title: "Build",
    text:
        "Specialized agents write the code on a task branch, kept away from tests and database migrations.",
  ),
  (
    number: "03",
    title: "Review",
    text:
        "A QA agent checks the change against the spec and writes tests for it. It has to pass to move on.",
  ),
  (
    number: "04",
    title: "Ship",
    text:
        "I approve the push, an agent reviews the pull request, and a person merges it.",
  ),
];

/// My own Claude Code plugin (AI Workflow section). Not the team's flow in
/// `aiSteps`: keep the two apart.
const aiWorkflowEyebrow = 'MY CLAUDE CODE PLUGIN · DECEMBER 2026';
const aiWorkflowTitle = 'My AI Workflow: Spec-first + Flowboard';
const aiWorkflowIntro =
    "I pictured how I wanted to build with AI: I make every decision, Claude does the typing, and nothing moves on until I say so. In December 2026 I built that idea with Claude Code into my own plugin, and every AI-coded task of mine now runs through it, from a one-line fix to a full rebuild.";

const aiWorkflowParts = [
  (
    title: 'spec-first skill',
    text:
        "Writes numbered requirements before any code, waits for my answers, then writes tests first and the code after.",
  ),
  (
    title: 'Flowboard',
    text:
        "A local page for each task: the plan and questions, boxes for what runs, every file change as it's written, then the result, checks, PR and CI.",
  ),
  (
    title: 'Reviewer agents',
    text:
        "Code and UI reviewers for Flutter and Compose that only read code: logic against the spec, and layouts on every screen size.",
  ),
  (
    title: 'Tester agents',
    text:
        "Drive the real app on an emulator, a simulator or in Chrome, and run only when I ask.",
  ),
  (
    title: 'Stack skills',
    text:
        "My own patterns for Compose, Flutter and Firebase, steps for release builds, and a content check that compares an app's text with its code.",
  ),
];

const aiWorkflowSteps = [
  (
    number: "01",
    title: "Plan",
    text:
        "Claude writes the spec and asks its questions on the Flowboard. Nothing is coded until I answer.",
  ),
  (
    number: "02",
    title: "Code",
    text:
        "Tests first, then the code. Every changed file shows up on the board as it's written.",
  ),
  (
    number: "03",
    title: "Result",
    text:
        "What changed and what proves each requirement. I can still change what runs next.",
  ),
  (
    number: "04",
    title: "Checks",
    text:
        "Only the reviewers, content check and testers I ticked run. If they find issues, it stops and I pick Fix or Skip for each one.",
  ),
  (
    number: "05",
    title: "PR & CI",
    text:
        "A signed commit and pull request, with CI watched on GitHub. I do the merging.",
  ),
];

const aiWorkflowSkills = [
  'CLAUDE CODE PLUGIN',
  'CUSTOM SKILLS',
  'SUBAGENTS',
  'HOOKS',
  'PYTHON',
  'SPEC-FIRST',
];

/// Screenshots of the Flowboard from the change that added this section,
/// in checkpoint order. The first is the section's preview.
const aiWorkflowImages = [
  'assets/personal/ai-workflow/01-plan.webp',
  'assets/personal/ai-workflow/02-progress.webp',
  'assets/personal/ai-workflow/03-diff.webp',
  'assets/personal/ai-workflow/04-result.webp',
  'assets/personal/ai-workflow/05-checks.webp',
  'assets/personal/ai-workflow/06-pr.webp',
];

const workHighlightItems = [
  (
    title: "Pharmacy point-of-sale app",
    status: "NDA · LIVE",
    description:
        "Pharmacies scan a patient's e-prescription, dispense the medicines covered by their health benefits or out-of-pocket, add e-signature, and print a receipt, all on a handheld POS device.",
    tech: [
      'LEAD',
      'HEALTHCARE',
      'NATIVE ANDROID',
      'KOTLIN',
      'XML',
      'SUNMI POS',
      'THERMAL RECEIPT PRINTING',
      'QR SCANNER',
    ],
    bullets: [
      "Built it from an empty project as the lead",
      "Partial dispensing with benefit balance checks, so benefits are never over-dispensed",
      "Out-of-pocket payment when a patient's benefits don't cover the full prescription",
      "QR scanning for faster processing",
      "E-signature as proof of dispensing, plus thermal receipt printing",
      "Supports English and Filipino",
    ],
  ),
  (
    title: "Beneficiary onboarding (KYC) app",
    status: "NDA · LIVE",
    description:
        "Field officers register people for an assistance program and verify their identity, even in areas with no signal. Records sync once they're back online.",
    tech: [
      'LEAD',
      'IDENTITY VERIFICATION',
      'NATIVE ANDROID',
      'KOTLIN',
      'XML',
      'OFFLINE-FIRST',
      'ML KIT',
    ],
    bullets: [
      "ID capture, face detection, and document and QR scanning with ML Kit",
      "E-signature as another source of verification",
      "Background image compression, zipping images, and notifications",
      "Offline records with backup, search, duplicate checks and safe database migrations",
      "Fixed recurring field issues and shipped it to production with a migration guide",
    ],
  ),
  (
    title: "Farm services app",
    status: "NDA · LIVE",
    description:
        "Farmers map their land, track each crop season, and book services like hauling, land preparation and drone spraying from their phone. They can also sell their harvest, pre-order supplies and pay through an in-app wallet.",
    tech: [
      'AGRICULTURE',
      'NATIVE ANDROID',
      'KOTLIN',
      'XML',
      'BOOKING',
      'GOOGLE MAPS',
    ],
    bullets: [
      "Main builder of service booking: step-by-step booking, tracking, cancellation, ratings and problem reports",
      "Built crop season tracking, with photos for each growth phase through to harvest",
      "Redesigned the farm geotagging flow, where farmers trace their land on Google Maps",
      "Built the sell-stock and trading screens, supply pre-orders, and a new payment method screen",
    ],
  ),
];
