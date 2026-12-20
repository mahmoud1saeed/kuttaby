Kuttaby — كُتّابي (دار الفاروق)

An offline-first, Arabic RTL Flutter Android application built to help Quran Kuttab teachers manage students, families & siblings, flexible schedules, monthly subscriptions, expenses, optional attendance & educational progress, Khatmah/Ijazah achievements, and automated Google Drive backups—all from one phone with zero backend server cost.

تطبيق كُتّابي (دار الفاروق): مساعد إداري يعمل بالكامل بدون إنترنت لمشايخ الكتاتيب وحلقات تحفيظ القرآن الكريم، لإدارة الطلاب والعائلات والإخوات والمواعيد والاشتراكات الشهرية والنسخ الاحتياطي التلقائي على Google Drive بواجهة عربية بسيطة وهادئة تدعم الوضع الفاتح والداكن.

Key Features

Configurable Schedules (المواعيد والحلقات): Create, edit, and deactivate study sessions (e.g., morning boys / evening girls) with Arabic time pickers. Students can also be added without assigning a schedule.

Students & Siblings / Families (الطلاب والعائلات والإخوات):

Link multiple siblings under one parent/family record even across different schedules.

Dedicated Families & Siblings tab plus a live Siblings section inside each Student Profile.

Atomic family merge, link/add children directly inside a family, and safe family deletion (preserving student and payment history).

Flexible Finance Engine (الحسابات والاشتراكات):

Custom payment plans (fixed monthly, 3 days/week, custom plans).

Lazy monthly billing for active students with frozen historical amounts (baseAmount, discountAmount, requiredAmount).

Support for full, partial (multiple transactions per month), custom, permanent exempt, and single-month exempt statuses.

Atomic Family Bulk Payments with shared batchId and one-tap undo.

Kuttab expense tracking and automatic net monthly income calculation.

Dashboard Privacy: Financial figures are kept out of the main dashboard so amounts are never exposed when someone sits nearby.

Optional Progress, Attendance & Achievements:

Quick categorized notes (StudentNote) and optional append-only educational progress timeline (StudentProgress).

Optional fast attendance (students default to present; canceled sessions are excluded from consecutive-absence alerts).

Khatmah & Ijazah Distinction (achievements): Highlight students who completed a Khatmah or earned an Ijazah with specific Riwayah presets or custom Riwayah, plus a dedicated "الخاتمون والمجازون" page.

Arabic WhatsApp Quick Actions: Editable Arabic message templates (absence notice, payment reminder, student/family monthly summary) opening pre-filled WhatsApp chats without paid APIs.

Automated Cloud & Local Backup:

Google Drive appDataFolder Auto-Backup: One-time Google Sign-In (drive.appdata scope only), silent background upload when online and dirty changes exist, retaining the latest 3 snapshots, plus one-tap restore on a fresh install.

Local Fallback: Export and restore verified .kuttaby (and .sqlite) snapshots using SQLite VACUUM INTO and PRAGMA integrity_check.

In-App Updates & Polish:

Built-in GitHub Releases update checker and streamed APK downloader/installer (mahmoud1saeed/kuttaby).

Seamless emerald Android Native Splash + animated Arabic calligraphy splash (دار الفاروق), Light/Dark/System Material 3 themes, and adaptive launcher icon.

Tech Stack & Architecture

Framework: Flutter (Android, Material 3, Arabic RTL)

Architecture: Feature-First Clean Architecture (domain / data / presentation) with strict pure-Dart domain/ boundaries and modular files (<= 150 lines per non-generated file)

State Management: flutter_bloc (Cubit) + equatable

Local Database: drift (SQLite v5, foreign keys enabled, atomic db.transaction() writes, versioned migrations) + shared_preferences

Navigation & DI: go_router + get_it

Cloud & Utilities: google_sign_in, googleapis (drive.appdata), connectivity_plus, url_launcher, file_picker, share_plus, package_info_plus, open_filex

Project Structure

lib/
├── core/
│   ├── backup/        # SQLite VACUUM INTO snapshot, Drive appDataFolder, local .kuttaby export/import
│   ├── database/      # Drift AppDatabase (v5), tables/, daos/, migrations
│   ├── di/            # Feature-modular get_it registrations
│   ├── errors/        # Domain Failure & Result types
│   ├── router/        # go_router 4-tab shell + nested routes
│   ├── theme/         # Material 3 Light & Dark Arabic RTL themes
│   ├── update/        # GitHub Releases update checker & APK installer
│   └── utils/         # Formatters, Arabic WhatsApp templates & launcher
├── features/
│   ├── achievements/  # Khatmah & Ijazah tracking by Riwayah
│   ├── attendance/    # Optional sessions, attendance & absence alerts
│   ├── dashboard/     # Privacy-friendly daily overview
│   ├── expenses/      # Kuttab expenses tracking
│   ├── families/      # Siblings, family cards, merge & delete
│   ├── finance/       # Monthly closing, arrears & net summary
│   ├── payments/      # Plans, lazy billing, transactions & bulk payments
│   ├── schedules/     # Configurable sessions with Arabic time pickers
│   ├── settings/      # Kuttab info, theme, templates, backup & updates
│   ├── splash/        # Animated "دار الفاروق" launch screen
│   ├── student_notes/ # Quick categorized notes
│   ├── student_progress/ # Optional educational evaluations timeline
│   └── students/      # Student CRUD, archive, profile & filters
└── main.dart


Getting Started & Build

Prerequisites

Flutter SDK (Dart >= 3.13.x)

Android signing keystore (android/app/kuttaby-release.jks) and android/key.properties (gitignored) for signed release builds

Google Cloud Console project with Google Drive API enabled, an Android OAuth 2.0 Client ID (com.kuttaby.app + release SHA-1), and a Web OAuth 2.0 Client ID for serverClientId

Commands

# Install dependencies & generate Drift code
flutter pub get
dart run build_runner build

# Verify formatting, static analysis, and unit tests
dart format .
flutter analyze
flutter test

# Build signed arm64 release APK with Google Sign-In Web Client ID
flutter build apk --release --target-platform android-arm64 \
  --dart-define=GOOGLE_SERVER_CLIENT_ID=<YOUR_WEB_CLIENT_ID>.apps.googleusercontent.com


Privacy & Releases

Privacy Policy: https://mahmoudsaeedm24.github.io/kuttaby-docs/privacy.html

Releases: Download the latest signed Android APK from the GitHub Releases page.
