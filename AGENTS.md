# Project Rules — Kuttab Management App (تطبيق إدارة الكُتّاب)

> **Scope:** Project-level rules for Google Antigravity. Overrides global Hive and file-length defaults for this repository. Read `SRS.md` before implementing any milestone.

## 1. Tech Stack & Global Skill Overrides
- **Framework:** Flutter (Android, Offline-First, Material 3, Arabic RTL default).
- **Database OVERRIDE (Mandatory):** Use **Drift (SQLite)** (`drift`, `sqlite3_flutter_libs`, `drift_dev`) instead of Hive. Do NOT introduce Hive anywhere in this repo.
- **Settings / Flags:** `shared_preferences` (app settings, `hasPendingBackup`, `lastBackupAt`, WhatsApp templates, absence alert threshold).
- **State / DI / Routing:** `flutter_bloc` (`Cubit` default), `get_it`, `go_router`, `equatable`.
- **Cloud Backup:** `google_sign_in`, `googleapis` (`drive.appdata` scope ONLY), `connectivity_plus`.
- **Sharing / Certificates:** `url_launcher` (WhatsApp deep links), `pdf` / `printing` / `share_plus` (M5).

## 2. Strict Clean Architecture & Simplicity Rules
Follow `flutter-clean-arch` bottom-up (`domain/` → `data/` → `di` → `presentation/`) with these **stricter project overrides**:

1. **Hard File-Size Cap (`<= 150` lines):** Every non-generated `.dart` file (excluding `*.g.dart`) MUST be **`<= 150` lines**. Never exceed 150 lines—split proactively.
2. **Split Components with Logic:** If a screen or widget has more than one interactive component or sub-logic (e.g., search/filter bar, form sheet, payment dialog, summary card, sibling list), extract each into its own focused file under `presentation/widgets/` (and its own Cubit if it owns independent state). Pages (`*_page.dart`) should only compose widgets and wire state.
3. **Clear, Descriptive File Names (No Dumping Grounds):**
   - One primary class or widget per file; filename must match the class name clearly (e.g., `student_list_card.dart`, `add_student_sheet.dart`, `family_bulk_payment_dialog.dart`, `record_payment_usecase.dart`, `students_cubit.dart`).
   - Avoid vague catch-all files (`widgets.dart`, `helpers.dart`, `misc.dart`) and avoid unnecessary wrapper layers or empty folders.
4. **Strict Layer Boundaries:**
   - **`domain/`** — Pure Dart ONLY (**zero** `package:flutter/`, `drift`, or `/data/` imports):
     - `entities/<entity>.dart` (`Equatable`, immutable)
     - `repositories/<feature>_repository.dart` (abstract contract)
     - `usecases/<verb>_<noun>_usecase.dart` (single-responsibility `call()`)
   - **`data/`** — Drift implementation:
     - `mappers/<entity>_mapper.dart` (Drift row/companion ↔ Domain entity)
     - `datasources/<feature>_local_datasource.dart` (wraps Drift DAO queries)
     - `repositories/<feature>_repository_impl.dart` (implements Domain contract, maps exceptions to Domain failures)
   - **`presentation/`**:
     - `cubit/<feature>_state.dart` & `<feature>_cubit.dart` (immutable states; delegates all business/financial logic to Use Cases)
     - `pages/<screen>_page.dart` & `widgets/<component>_widget.dart` (or descriptive noun like `student_card.dart`, `payment_status_badge.dart`)
   - **`get_it` DI:** DataSources, Repositories (bound to abstractions), and UseCases as `LazySingleton`; Cubits as `Factory`.

## 3. Folder Structure (Feature-First)
```text
lib/
├── core/
│   ├── database/          # Drift AppDatabase, tables/, daos/, migrations
│   ├── backup/            # VACUUM INTO snapshot, Drive appDataFolder, local export/import
│   ├── di/                # get_it service locator (split by feature if > 150 lines)
│   ├── errors/            # Domain Failure classes
│   ├── router/            # go_router config (4 bottom-nav tabs + nested routes)
│   ├── theme/             # Material 3 Arabic RTL theme (calm palette, >= 48dp targets)
│   └── utils/             # Focused formatters (currency_formatter.dart, whatsapp_launcher.dart)
├── features/
│   ├── dashboard/
│   ├── schedules/
│   ├── students/
│   ├── families/
│   ├── student_notes/
│   ├── student_progress/
│   ├── attendance/
│   ├── payments/
│   ├── expenses/
│   ├── motivation/
│   └── settings/
└── main.dart
```

## 4. Non-Negotiable Domain Invariants
1. **Optionality First:** Attendance and structured educational evaluations are strictly optional. Never block navigation, billing, or student management on missing attendance/progress records.
2. **Soft Delete Only:** Never hard-delete a `Schedule` or `Student` with historical records; use `isActive = false` / `archivedAt`.
3. **Financial Separation & History:**
   - Never mutate past `MonthlyPayment.requiredAmount` when a `PaymentPlan` price changes.
   - Always record individual payments in `PaymentTransaction`; compute `MonthlyPayment.paidAmount` and `status` from transactions.
   - Generate `MonthlyPayment` rows lazily when a month is opened, for **active** students only.
   - Distinguish **permanent exemption** (`Student.feeType == exempt`) from **single-month exemption** (`MonthlyPayment.status == exempt`).
4. **Atomic Multi-Row Writes:** Wrap **Family Bulk Payments** (sharing a single `batchId` across `PaymentTransaction` rows), **Bulk Payment Undo**, and **Family Merge** inside `db.transaction(() async { ... })`.
5. **No Student Photos in v1:** Keep backups lightweight (< 1 MB) for fast mobile uploads.
6. **Safe SQLite Backup & Restore:**
   - Create backups via `VACUUM INTO '<temp_path>'` (never raw-copy an open WAL file).
   - Before restoring, run `PRAGMA integrity_check` and verify `schemaVersion`, then `await db.close()`, replace the DB file (deleting `-wal` and `-shm`), and re-initialize.
   - Keep local file Export/Import as a fallback alongside Google Drive `appDataFolder`.
7. **WhatsApp Policy:** Open pre-filled `https://wa.me/...` chats via `url_launcher`; never auto-send messages or require paid APIs.

## 5. UX & Arabic RTL Constraints
- Full Arabic RTL layout, one-handed usability, large tap targets (min 48dp), calm high-contrast Material 3 palette, `const` constructors everywhere possible.
- Confirmation dialogs required for destructive actions, family merges, bulk payment reversals, and backup restores.

## 6. Build Policy (CRITICAL)
- **DO NOT run any build commands automatically** (`flutter build ...`, `./gradlew ...`, `flutter run`, or `dart run build_runner build`). The user runs all build operations manually—when a build or code-gen step is needed, stop and tell the user the exact command to run.
- **Unsandboxed Fallback:** If a build command is ever executed (e.g., explicitly requested by the user), **ALWAYS run it outside the sandbox (non-sandboxed)** so it does not hang or fail.

## 7. Execution & Verification Workflow
- Plan the exact file list (`domain/`, `data/`, `presentation/`, `di`) before coding each feature; no empty folders or unused placeholders.
- Implement strictly milestone by milestone (`M1` → `M5` in `SRS.md`); do not jump ahead without confirmation.
- Mandatory verification before finishing any task:
  1. Confirm **every non-generated `.dart` file is `<= 150` lines** and **zero** `flutter`/`drift`/`data` imports exist in `domain/`.
  2. `dart format .`
  3. `flutter analyze` (0 issues — after the user runs `build_runner` if Drift tables/DAOs changed)
  4. Targeted `flutter test` (mandatory unit tests for Use Cases, Cubits, financial calculations, lazy billing, atomic family bulk payment/merge, and backup validation).
