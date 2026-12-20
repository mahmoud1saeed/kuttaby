# Software Requirements Specification (SRS)
## Kuttab Management App — تطبيق إدارة الكُتّاب

## 1. Overview & Philosophy
An offline-first Arabic (RTL) Android application built with Flutter for a Kuttab Sheikh to manage schedules, students, families/siblings, flexible monthly subscriptions, expenses, quick notes, optional educational progress, optional attendance, and automated Google Drive backups.

**Core Principle:** The app adapts to the Sheikh's routine—not the reverse. Every tracking feature (attendance, structured evaluations, achievements, expenses) is optional and never blocks core student/family/payment workflows.

## 2. Navigation Architecture (4 Bottom Tabs)
1. **الرئيسية (Dashboard):** Kuttab name, current month collection/remaining summary, arrears alerts, latest quick notes, students needing follow-up, today's schedules, quick shortcuts (Add Student, Quick Note, Expense), link to **الخاتمون والمجازون**.
2. **الطلاب (Students):** Two inner tabs:
   - **كل الطلاب:** Search (name/phone), filter (schedule, active/archived, Khatmah/Ijazah distinction: الكل / خاتمون / مجازون), achievement badges on cards, tap → Student Profile.
   - **العائلات والإخوات:** Family cards showing parent name, linked siblings & their schedules (even across different sessions), combined monthly due/paid/remaining, one-tap WhatsApp, and Bulk Payment trigger.
   - **ملف الطالب (Student Profile):** Personal info with Khatmah/Ijazah badges, schedule & plan, **إخواته** section (tap sibling → sibling profile or family card), **الختمات والإجازات** (multiple achievements per student), notes, optional educational progress, payments history, optional attendance history.
3. **الحسابات (Finance):** Month selector, KPIs (total due, collected, remaining, net after expenses), status counts & filters (Full / Partial / Unpaid / Exempt), arrears list with one-tap WhatsApp, and Expenses sub-tab.
4. **الإعدادات (Settings):** Kuttab info, Schedules CRUD, Payment Plans CRUD, **الخاتمون والمجازون** directory, Evaluation levels customization, Absence alert threshold, WhatsApp templates, Backup & Restore (Google Drive Auto-Backup + Local Export/Import).

## 3. Functional Requirements

### 3.1 Schedules (المواعيد)
- Sheikh creates/edits/deactivates schedules dynamically (e.g., صباحي صبيان، مسائي بنات).
- Transfer student between schedules while preserving historical attendance and payment records.
- Never hard-delete a schedule with history; deactivate (`isActive = false`).

### 3.2 Students & Families (الطلاب والعائلات والإخوات)
- Student CRUD + Archive (`archivedAt`, `isActive = false`) without deleting history. No student photos in v1.
- Link multiple students to one `Family` (shared parent name, primary/alt phone, relationship, notes).
- Operations: add student to existing family, create family, move student between families, unlink student, **merge two families** atomically while preserving all student/financial history.

### 3.3 Notes & Optional Educational Profile (الملاحظات والمتابعة التعليمية)
- **Quick Free Notes (`StudentNote`):** Fast text entry with optional category (`educational`, `behavior`, `admin`, `parent_contact`, `general`), editable/deletable.
- **Optional Structured Progress (`StudentProgress`):** Append-only chronological history (never overwrite past records). Optional levels (customizable chips: ممتاز، جيد جدًا، جيد، يحتاج تحسين) across Memorization, Tajweed, Reading, Behavior + optional strengths, improvement areas, and notes.

### 3.4 Optional Attendance (الحضور والغياب)
- Open a `Session` for a schedule/date; active students default to `present`, Sheikh taps only `absent` or `excused`.
- Support canceled sessions (`Session.status = canceled`, `cancellationReason`) excluded from absence alerts.
- Configurable consecutive-absence alert threshold (e.g., 3 sessions).

### 3.5 Payments, Discounts & Expenses (النظام المالي)
- **Payment Plans:** Sheikh defines plans (name, `defaultAmount`, optional `daysPerWeek`, description, `isActive`).
- **Student Fee Type:** `plan` (uses linked plan), `custom` (uses `customAmount`), or `exempt` (permanently exempt).
- **Sibling Discounts:** Fixed amount or percentage, applied per-student or on 2nd+ sibling, stored transparently per month as `baseAmount` − `discountAmount` = `requiredAmount`.
- **Lazy Monthly Billing:** `MonthlyPayment` rows are generated automatically when a month is viewed/opened for **active** students only. Historical `requiredAmount` is frozen and unaffected by later plan edits.
- **Monthly Statuses:** `full`, `partial`, `unpaid`, `exempt` (allows single-month exemption without altering `Student.feeType`).
- **Transactions (`PaymentTransaction`):** Multiple partial payments per month; each stores `amount`, `paidAt`, `notes`, and optional `batchId`.
- **Family Bulk Payment:** Enter one lump sum from the Family screen, auto-distribute across siblings' open balances, allow Sheikh to review/adjust per child, then commit atomically under one `batchId` (enabling one-tap undo).
- **Expenses:** Record Kuttab expenses (rent, electricity, prizes, mushafs, supplies); dashboard computes `Net Month = Total Collected − Total Expenses`.

### 3.6 WhatsApp Quick Actions (التواصل عبر واتساب)
- Editable message templates in Settings with placeholders (`{student_name}`, `{remaining_amount}`, `{kuttab_name}`, `{month}`, `{siblings_summary}`).
- Three defaults: Absence Notice, Payment/Remaining Reminder, Monthly Summary (single student or combined siblings). Opens WhatsApp pre-filled; Sheikh reviews and taps send.

### 3.7 Khatmah & Ijazah Distinction (الختمات والإجازات)
- **Student Achievements (`StudentAchievement`):** Multiple achievements per student with full CRUD (add, edit, delete).
- **Fields:** `type` (`khatmah` | `ijazah`), optional `riwayah`, `achievedDate` (`YYYY-MM-DD`), optional `notes`, `createdAt`.
- **Riwayah Presets:** حفص عن عاصم، شعبة عن عاصم، ورش عن نافع، قالون عن نافع، الدوري عن أبي عمرو، خلف عن حمزة — plus custom free-text input.
- **Distinguished Students Page (الخاتمون والمجازون):** Dedicated screen filterable by `type` & `riwayah`, linked from Dashboard & Settings.
- **Inline Badges & Filters:** Badges (`خاتم` / `مجاز • الرواية`) on `StudentListCard` and `StudentProfileHeaderCard`; filter chips (`الكل` / `خاتمون` / `مجازون`) in the Students tab.

### 3.8 Cloud & Local Backup (النسخ الاحتياطي والاستعادة)
- **Google Drive `appDataFolder`:** One-time Google Sign-In with the Sheikh's Gmail (`drive.appdata` scope). Hidden app folder prevents accidental deletion; zero server cost.
- **Auto-Backup on Connectivity:** Track dirty state (`hasPendingBackup`); when internet is available (`connectivity_plus`) and changes exist, upload silently in the background, retaining the latest 3 backups. Include manual "Backup Now" + last backup timestamp.
- **Auto-Detect Restore:** On fresh install/new device after Google Sign-In, check `appDataFolder` and prompt one-tap restore if a backup exists.
- **Integrity:** Snapshot via SQLite `VACUUM INTO`; validate `PRAGMA integrity_check` + `schemaVersion` before closing Drift DB and replacing files. Keep local file Export/Import as offline fallback.

## 4. Relational Data Model (Drift / SQLite)

| Table | Key Columns & Constraints |
| :--- | :--- |
| `schedules` | `id` (PK), `name`, `category` (`boys`/`girls`/`general`), `days` (JSON/CSV), `startTime`, `endTime`, `description?`, `isActive` |
| `families` | `id` (PK), `parentName`, `parentPhone`, `alternativePhone?`, `relationship?`, `notes?`, `createdAt` |
| `payment_plans` | `id` (PK), `name`, `defaultAmount`, `daysPerWeek?`, `description?`, `isActive` |
| `students` | `id` (PK), `name`, `birthDate?`, `phone?`, `scheduleId` (FK→`schedules`), `planId?` (FK→`payment_plans`), `familyId?` (FK→`families`), `feeType` (`plan`/`exempt`/`custom`), `customAmount?`, `discountType?` (`fixed`/`percent`), `discountValue?`, `notes?`, `isActive`, `createdAt`, `archivedAt?` |
| `monthly_payments` | `id` (PK), `studentId` (FK→`students`), `monthYear` (`YYYY-MM`), `baseAmount`, `discountAmount`, `requiredAmount`, `paidAmount`, `status` (`full`/`partial`/`unpaid`/`exempt`), `notes?`, `createdAt` — **Unique(`studentId`, `monthYear`)** |
| `payment_transactions` | `id` (PK), `monthlyPaymentId` (FK→`monthly_payments`), `batchId?` (for family bulk payment), `amount`, `paidAt`, `notes?` |
| `student_notes` | `id` (PK), `studentId` (FK→`students`), `content`, `category`, `createdAt`, `updatedAt` |
| `student_progress` | `id` (PK), `studentId` (FK→`students`), `date`, `memorizationLevel?`, `tajweedLevel?`, `readingLevel?`, `behaviorLevel?`, `strengths?`, `improvementAreas?`, `notes?` |
| `sessions` | `id` (PK), `scheduleId` (FK→`schedules`), `date` (`YYYY-MM-DD`), `status` (`held`/`canceled`), `cancellationReason?` — **Unique(`scheduleId`, `date`)** |
| `attendance_records` | `id` (PK), `studentId` (FK→`students`), `scheduleId` (FK→`schedules`), `sessionId` (FK→`sessions`), `date`, `status` (`present`/`absent`/`excused`) — **Unique(`studentId`, `sessionId`)** |
| `expenses` | `id` (PK), `title`, `amount`, `category`, `date`, `notes?` |
| `student_achievements` | `id` (PK), `studentId` (FK→`students`), `type` (`khatmah`/`ijazah`), `riwayah?`, `achievedDate` (`YYYY-MM-DD`), `notes?`, `createdAt` |

*`AppSettings` stored in `shared_preferences`: `kuttabName`, `absenceAlertThreshold`, `whatsappTemplates`, `evaluationLevels`, `hasPendingBackup`, `lastBackupAt`, `googleAccountEmail`.*

## 5. Implementation Roadmap (Milestones)

| Milestone | Scope & Deliverable |
| :--- | :--- |
| **M1 — Core Foundation** | Flutter setup, Arabic RTL theme, `go_router` 4 tabs, `get_it`, Drift DB & DAOs, Schedules CRUD, Students CRUD & Archive, Families/Siblings linking & merge, Student Profile, Quick Free Notes. |
| **M2 — Finance Engine** | Payment Plans CRUD, Lazy `MonthlyPayment` generation, sibling discounts, `PaymentTransaction` partial payments, single-month vs permanent exempt, Family Bulk Payment (atomic + undo via `batchId`), Arrears & Month Closing, Expenses & Net Income. |
| **M3 — Backup & WhatsApp (First Shippable Release)** | `VACUUM INTO` snapshot & verified Restore, Google Drive `appDataFolder` Sign-In + auto-backup on connectivity (keep last 3) + auto-detect restore, Local Export/Import fallback, Editable WhatsApp templates & quick actions. |
| **M4 — Optional Progress & Attendance** | Lightweight structured `StudentProgress` (chips + history timeline), optional `Session` & `AttendanceRecord` (default present, canceled sessions), consecutive-absence alerts on Dashboard. |
| **M5 — Khatmah & Ijazah Distinction** | Drift v4 `student_achievements` table/DAO/migration, `features/achievements/` CRUD + Riwayah presets & custom input, "الخاتمون والمجازون" page (filter by type & riwayah) linked from Dashboard & Settings, student card/profile badges & Students tab filter chips, unit/DAO/migration tests. |
