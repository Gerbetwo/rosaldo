# Ride-Hailing Fleet & Driver Accountability App — Software Requirements Specification (SRS)

**Target Platform:** Android (Primary), Linux Desktop (Fast local dev/testing via Flutter)  
**Technology Stack:** Flutter (Dart), Offline-First Local Database, Excel/CSV Export  
**Business Context:** A vehicle owner contracts a driver (e.g., family member) to operate on ride-hailing platforms such as InDrive, Uber, or DiDi. Currently, there is no structured tracking of gross earnings, fuel consumption, fuel prices, mileage, or maintenance costs. The owner needs reliable, effortless data collection to evaluate true net profitability and settle payouts transparently.

---

## 1. Domain Analysis & Core Actors

### 1.1 Actors
* **Driver (Primary Daily User):** Operates the vehicle. Needs an ultra-fast, low-friction interface (less than 15 seconds per entry) to log shift start/end odometer readings, daily earnings, fuel refills, and incidental expenses while on the road.
* **Vehicle Owner (Business Stakeholder / Auditor):** Reviews the accumulated data, verifies whether the vehicle is generating a real net profit after all operating costs, calculates the driver's share/payout, and archives periodic Excel reports received via WhatsApp or Email.

### 1.2 Supported Settlement Models
Because owner-driver agreements in ride-hailing vary, the system should support two configurable settlement models:
1. **Percentage Split (e.g., 60% Owner / 40% Driver):** Applied either on *Gross Earnings* or *Net Earnings after Fuel & App Commissions*.
2. **Fixed Daily/Weekly Quota ("Tarifa / Entrega"):** The driver pays a fixed agreed amount per active shift/week to the owner and keeps the remainder (while still logging fuel and mileage to evaluate total business health).

---

## 2. User Stories (HU) & Acceptance Criteria

### Epic 1: Vehicle & Business Configuration

#### HU-01: Vehicle Profile & Agreement Setup
> **As a** vehicle owner,  
> **I want to** configure the vehicle's basic details, currency, measurement units, and driver payout rules,  
> **so that** all calculations and exported reports accurately reflect our specific business agreement.

**Acceptance Criteria:**
* **Given** the app is launched for the first time (or from Settings),  
  **When** the user enters the vehicle plate/alias, current odometer reading, currency symbol (e.g., COP, USD), distance unit (km or mi), fuel volume unit (Gallons or Liters), and payout model (Percentage Split or Fixed Quota),  
  **Then** the configuration is saved locally and automatically applied to all future shift calculations and dashboards.
* **Given** an existing configuration,  
  **When** the user updates the payout percentage or quota,  
  **Then** the new rule applies only to future shifts without corrupting historical settlement records.

---

### Epic 2: Daily Shift & Earnings Tracking

#### HU-02: Start a Work Shift
> **As a** driver,  
> **I want to** start my work shift by logging the starting odometer reading and timestamp with one tap,  
> **so that** exact mileage and hours worked are tracked accurately without manual math.

**Acceptance Criteria:**
* **Given** no active shift is currently open,  
  **When** the driver taps "Start Shift",  
  **Then** the app pre-fills the starting odometer with the last recorded closing odometer (editable if personal kilometers were driven in between) and records the exact start date/time.
* **Given** the driver enters a starting odometer value lower than the previous closing odometer,  
  **When** they attempt to start the shift,  
  **Then** the app displays a clear validation warning and prevents saving an invalid negative mileage jump unless explicitly confirmed as an odometer correction.

#### HU-03: Close a Work Shift & Record Gross Earnings
> **As a** driver,  
> **I want to** close my shift by entering the ending odometer and total earnings (broken down by cash and digital transfers),  
> **so that** the daily distance, working hours, and gross income are immediately captured.

**Acceptance Criteria:**
* **Given** an active shift is in progress,  
  **When** the driver taps "End Shift" and inputs the ending odometer, cash collected, digital/bank transfers received, and optional trip count or platform tag (e.g., InDrive, Uber, Private),  
  **Then** the app automatically computes total distance driven, shift duration, gross earnings, and earnings per kilometer.
* **Given** the ending odometer entered is less than the starting odometer,  
  **When** the driver tries to save,  
  **Then** the form blocks submission and highlights the odometer field with a clear error message.

#### HU-04: Quick Single-Entry Daily Log (Retroactive / Batch Mode)
> **As a** driver who forgot to tap "Start Shift",  
> **I want to** log a completed day's shift in a single fast screen,  
> **so that** I never skip a day of tracking due to forgetting to start a timer.

**Acceptance Criteria:**
* **Given** the driver is on the Home screen,  
  **When** they select "Quick Add Past Shift",  
  **Then** they can pick the date, enter Start/End Odometer (or direct total km), and enter total earnings in under 15 seconds.

---

### Epic 3: Fuel & Expense Accountability

#### HU-05: Fast Fuel / Gas Refill Logging
> **As a** driver,  
> **I want to** quickly log every fuel stop with total amount paid, fuel unit price, volume (gallons/liters), and current odometer,  
> **so that** we know exact fuel costs, price trends, and real vehicle fuel efficiency.

**Acceptance Criteria:**
* **Given** the driver opens the "Add Fuel" modal,  
  **When** the driver enters any **two** of the three numeric values (Total Cost, Price per Unit, Volume),  
  **Then** the app automatically calculates and fills the third value in real time.
* **Given** the fuel log is saved,  
  **When** the driver also records the odometer reading and whether it was a "Full Tank",  
  **Then** the system links the expense to the active shift (or date) and updates the rolling fuel-efficiency metric (km per gallon/liter and fuel cost per km).

#### HU-06: Categorized Operational & Maintenance Expense Logging
> **As a** driver or owner,  
> **I want to** log non-fuel expenses under predefined categories (InDrive/App Commission Top-ups, Car Wash, Oil Change, Tires, Mechanical Repair, Tolls, Parking, Insurance/Docs, Fines, Other),  
> **so that** hidden business costs are clearly separated and visible.

**Acceptance Criteria:**
* **Given** the user opens "Add Expense",  
  **When** they select a category icon, input the amount, choose who paid ("Deducted from Daily Cash" vs. "Paid by Owner"), and add an optional short note,  
  **Then** the expense is stored immediately and reflected in both the daily settlement and overall profitability metrics.

#### HU-07: Optional Receipt & Odometer Photo Evidence
> **As a** vehicle owner,  
> **I want** the driver to be able to snap a quick photo of a gas receipt, repair invoice, or dashboard odometer,  
> **so that** there is visual accountability and zero misunderstandings over numbers.

**Acceptance Criteria:**
* **Given** a Fuel, Expense, or Shift form is open,  
  **When** the user taps the camera icon,  
  **Then** they can capture a compressed photo (or pick from gallery) linked locally to that record.
* **Given** a photo is attached,  
  **When** the user views the record in history,  
  **Then** they can tap the thumbnail to inspect the full image.

---

### Epic 4: Profitability Dashboard & History

#### HU-08: Business Viability Dashboard (Is It Worth It?)
> **As a** vehicle owner,  
> **I want to** see a clean summary dashboard filterable by Today, This Week, This Month, or Custom Date Range,  
> **so that** I can immediately understand if the car is profitable or losing money.

**Acceptance Criteria:**
* **Given** at least one shift or expense exists in the selected date range,  
  **When** the user views the Dashboard,  
  **Then** the screen displays:
  1. Total Gross Earnings
  2. Total Expenses (Fuel + App Commissions + Maintenance/Other)
  3. **True Net Profit** (clearly color-coded green for profit, red for loss)
  4. Owner Share vs. Driver Share (Settlement Breakdown)
  5. Key Efficiency Indicators: Total Distance, Net Profit per km, Fuel Cost per km, and Profit Margin (%).
* **Given** the selected range has no records,  
  **When** the Dashboard renders,  
  **Then** it shows a clean empty state with a prominent CTA button to log the first shift.

#### HU-09: Record History, Filtering & Safe Editing
> **As a** user,  
> **I want to** browse, filter, edit, or delete past shifts, fuel logs, and expenses,  
> **so that** I can fix typos without corrupting the data.

**Acceptance Criteria:**
* **Given** the History screen is open,  
  **When** the user filters by record type (All, Shifts, Fuel, Expenses) or date range,  
  **Then** matching items appear in reverse chronological order.
* **Given** the user taps a record to edit or delete,  
  **When** deleting, the app asks for confirmation (or provides an Undo snackbar) before permanently removing it, and recalculates dashboard totals immediately.

---

### Epic 5: Spreadsheet Export, Sharing & Backup

#### HU-10: Multi-Sheet Excel (`.xlsx`) & CSV Report Generation
> **As a** vehicle owner,  
> **I want to** export all tracked data for a chosen date range into a clean, well-structured Excel (`.xlsx`) file (or CSV),  
> **so that** I can open it on my computer or phone in Excel / Google Sheets for deeper accounting.

**Acceptance Criteria:**
* **Given** the user goes to the Export screen and selects a period (This Week, This Month, All Time, or Custom Range),  
  **When** they tap "Generate Excel (.xlsx)",  
  **Then** the app creates a valid `.xlsx` file within 3 seconds containing 4 formatted worksheets:
  1. `Summary_KPIs` (Executive financial summary & profitability metrics)
  2. `Daily_Shifts` (All shifts with odometer, distance, earnings, duration)
  3. `Fuel_Logs` (All fuel refills, prices, volumes, efficiency)
  4. `Expenses` (All categorized expenses, payer, notes)
* **Given** the user prefers lightweight raw data,  
  **When** they tap "Export CSV",  
  **Then** the app generates a UTF-8 encoded `.csv` ledger compatible with Excel and Google Sheets.

#### HU-11: One-Tap Sharing via WhatsApp, Email, or Cloud Drive
> **As a** driver or owner,  
> **I want to** send the generated Excel spreadsheet directly through WhatsApp, Gmail, or save it to Google Drive in one tap,  
> **so that** weekly or monthly reporting takes seconds.

**Acceptance Criteria:**
* **Given** an Excel or CSV report has been generated,  
  **When** the user taps "Share Report",  
  **Then** the native Android Share Sheet opens with the generated file attached (with a descriptive filename such as `CarReport_2026-11-01_to_2026-11-30.xlsx`) and a pre-filled text summary (Gross, Expenses, Net Profit) ready for WhatsApp or Email.

#### HU-12: Local Data Backup & Restore
> **As a** user,  
> **I want to** export and import a full database backup file (JSON or SQLite),  
> **so that** no financial history is lost if the phone is changed or reset.

**Acceptance Criteria:**
* **Given** the user is in Settings > Backup & Restore,  
  **When** they tap "Create Backup",  
  **Then** a portable backup file is generated and shareable to Google Drive / WhatsApp / local storage.
* **Given** a valid backup file is selected in "Restore Backup",  
  **When** the user confirms restoration,  
  **Then** the app validates the schema and restores all records cleanly.

---

## 3. Functional Requirements (RF)

| ID | Priority (MoSCoW) | Requirement Description |
| :--- | :--- | :--- |
| **RF-01** | **Must** | Allow configuration of vehicle details, currency, units (km/mi, gal/L), and driver settlement rules (% split or fixed quota). |
| **RF-02** | **Must** | Support starting and ending work shifts with timestamps, start/end odometer readings, and gross earnings (cash + digital). |
| **RF-03** | **Must** | Support retroactive single-screen shift entry for missed starts. |
| **RF-04** | **Must** | Provide a dedicated Fuel Log module that auto-calculates the 3rd field among Total Cost, Price/Unit, and Volume. |
| **RF-05** | **Must** | Provide categorized expense logging (App Commission/Top-up, Car Wash, Oil, Tires, Repairs, Tolls, Insurance, Fines, Other) with payer attribution (Driver Cash vs. Owner). |
| **RF-06** | **Must** | Automatically calculate daily, weekly, monthly, and custom-range KPIs (Gross, Total Costs, Net Profit, Settlement Split, Cost/km, Profit/km). |
| **RF-07** | **Must** | Generate structured multi-sheet Excel (`.xlsx`) files with clear headers, numeric formatting, and summary totals. |
| **RF-08** | **Must** | Trigger the OS native share sheet to send `.xlsx` / `.csv` files directly via WhatsApp, Email, Telegram, or Google Drive. |
| **RF-09** | **Must** | Provide full CRUD (Create, Read, Update, Delete) management over Shifts, Fuel Logs, and Expenses. |
| **RF-10** | **Should** | Support attaching compressed camera/gallery photos (receipts, odometer) to shift, fuel, and expense entries. |
| **RF-11** | **Should** | Generate a WhatsApp-ready plain-text daily summary ("Liquidación del Día") copyable/shareable with one tap. |
| **RF-12** | **Should** | Support full local JSON/DB backup export and restore. |
| **RF-13** | **Could** | Display visual charts (Income vs. Expenses bar chart, Expense category pie chart, Fuel price trend line). |
| **RF-14** | **Could** | Provide maintenance mileage reminders (e.g., alert every $5{,}000\text{ km}$ for oil change based on latest odometer). |
| **RF-15** | **Could** | Support multi-language switching (Spanish & English) cleanly via Flutter `l10n`. |

---

## 4. Non-Functional Requirements (RNF)

| ID | Category | Requirement Specification |
| :--- | :--- | :--- |
| **RNF-01** | **Offline-First** | 100% of core features (logging, dashboard, calculations, Excel generation) must function with zero internet connectivity. Internet is only needed when sharing via WhatsApp/Email. |
| **RNF-02** | **Speed & Efficiency** | App cold-start time must be $< 2\text{ s}$ on mid-range Android devices. Logging a fuel stop or expense must require $\le 4$ taps and take $< 15\text{ s}$. |
| **RNF-03** | **Usability & Ergonomics** | Designed for one-handed use inside a car: large touch targets ($\ge 48 \times 48\text{ dp}$), numeric keypad auto-focus on money/odometer fields, and high-contrast **Dark Mode** (critical for night driving without glare). |
| **RNF-04** | **Data Integrity** | All monetary amounts must be stored using exact integer minor units (or verified decimal arithmetic) to avoid floating-point rounding drift. Odometer inputs must validate logical progression. |
| **RNF-05** | **Storage Efficiency** | Receipt photos must be auto-compressed ($\le 300\text{ KB}$ per image) to prevent filling up the phone's storage. |
| **RNF-06** | **Portability & Compatibility** | Must run smoothly on Android 10 (API 29) through the latest Android versions on ARM64 and ARMv7 devices, and compile to Linux Desktop for rapid development. |
| **RNF-07** | **Privacy & Zero Friction** | No mandatory cloud account, email signup, or subscription paywall. All financial data stays strictly private on the user's device unless explicitly shared. |
| **RNF-08** | **Maintainability & AI-Readiness** | Clean Feature-First architecture, strict Dart lint rules, strongly typed models, and unit tests for all financial/KPI formulas and Excel export logic so AI agents (Antigravity/Gemini) can iterate safely without regressions. |

---

## 5. Informational Requirements (RI)

### 5.1 Core Data Entities (Local SQLite Schema)

#### 1. `vehicle_config`
| Field | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key |
| `vehicle_name` | `TEXT` | e.g., "Kia Picanto - ABC123" |
| `currency_code` | `TEXT` | e.g., `"COP"`, `"USD"` |
| `distance_unit` | `TEXT` | `"km"` or `"mi"` |
| `fuel_unit` | `TEXT` | `"gal"` or `"L"` |
| `settlement_type` | `TEXT` | `"PERCENT_GROSS"`, `"PERCENT_NET"`, `"FIXED_QUOTA"` |
| `owner_share_value` | `REAL` | e.g., `60.0` (%) or `70000.0` (daily fixed quota) |
| `last_known_odometer` | `REAL` | Automatically updated on shift/fuel logs |
| `oil_change_interval` | `REAL` | Optional maintenance threshold (e.g., `5000`) |

#### 2. `work_shifts`
| Field | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key (Auto-increment) |
| `start_time` | `DATETIME` | Required |
| `end_time` | `DATETIME` | Nullable while shift is active |
| `start_odometer` | `REAL` | Required, $\ge 0$ |
| `end_odometer` | `REAL` | Nullable while active; must be $\ge \text{start\_odometer}$ |
| `earnings_cash` | `REAL` | Gross cash earned |
| `earnings_digital` | `REAL` | Transfers / card / app wallet payouts |
| `trip_count` | `INTEGER` | Optional number of rides completed |
| `platform_tag` | `TEXT` | e.g., `"InDrive"`, `"Uber"`, `"Mixed"` |
| `notes` | `TEXT` | Optional observations |
| `photo_path` | `TEXT` | Optional local file path (odometer/app screenshot) |

#### 3. `fuel_logs`
| Field | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key |
| `shift_id` | `INTEGER` | Optional FK $\rightarrow$ `work_shifts.id` |
| `timestamp` | `DATETIME` | Required |
| `odometer` | `REAL` | Required for fuel economy tracking |
| `total_cost` | `REAL` | Required, $> 0$ |
| `price_per_unit` | `REAL` | Price per gallon or liter |
| `volume` | `REAL` | Gallons or liters purchased |
| `is_full_tank` | `BOOLEAN` | Enables exact km/unit calculation |
| `paid_by` | `TEXT` | `"DRIVER_CASH"` or `"OWNER"` |
| `station_name` | `TEXT` | Optional |
| `photo_path` | `TEXT` | Optional receipt photo |

#### 4. `expenses`
| Field | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key |
| `shift_id` | `INTEGER` | Optional FK $\rightarrow$ `work_shifts.id` |
| `timestamp` | `DATETIME` | Required |
| `category` | `TEXT` | Enum (`APP_COMMISSION`, `CAR_WASH`, `MAINTENANCE`, `REPAIR`, `TIRES`, `TOLLS_PARKING`, `INSURANCE_TAX`, `FINE`, `OTHER`) |
| `amount` | `REAL` | Required, $> 0$ |
| `paid_by` | `TEXT` | `"DRIVER_CASH"` or `"OWNER"` |
| `description` | `TEXT` | Short description |
| `photo_path` | `TEXT` | Optional receipt photo |

---

### 5.2 Financial & Operational KPI Formulas

For any selected period $P$:

* **Total Gross Earnings ($G$):**
  $$G = \sum (\text{earnings\_cash}_i + \text{earnings\_digital}_i)$$

* **Total Fuel Cost ($C_{\text{fuel}}$) and Other Operating Expenses ($C_{\text{ops}}$):**
  $$C_{\text{total}} = C_{\text{fuel}} + C_{\text{ops}}$$

* **Operating Profit Before Driver Payout ($P_{\text{op}}$):**
  $$P_{\text{op}} = G - C_{\text{total}}$$

* **Owner Net Profit ($P_{\text{owner}}$) & Driver Payout ($P_{\text{driver}}$):**
  * *If Percentage Split on Net:*
    $$P_{\text{owner}} = P_{\text{op}} \times \left(\frac{\text{owner\_share\_value}}{100}\right), \quad P_{\text{driver}} = P_{\text{op}} - P_{\text{owner}}$$
  * *If Fixed Daily Quota ($Q$) over $N$ active shifts:*
    $$P_{\text{owner}} = (Q \times N) - C_{\text{owner\_paid}}, \quad P_{\text{driver}} = G - (Q \times N) - C_{\text{driver\_paid}}$$

* **Profit Margin ($M$):**
  $$M = \begin{cases} \frac{P_{\text{op}}}{G} \times 100\% & \text{if } G > 0 \\ 0\% & \text{if } G = 0 \end{cases}$$

* **Total Distance Driven ($D$):**
  $$D = \sum (\text{end\_odometer}_i - \text{start\_odometer}_i)$$

* **Unit Economics (Crucial to decide if the car is worth operating):**
  $$\text{Gross per km} = \frac{G}{D}, \qquad \text{Fuel Cost per km} = \frac{C_{\text{fuel}}}{D}, \qquad \text{Net Operating Profit per km} = \frac{P_{\text{op}}}{D}$$

* **Average Fuel Efficiency ($E_{\text{fuel}}$):**
  $$E_{\text{fuel}} = \frac{D}{\sum \text{volume}_j}$$

---

### 5.3 Excel (`.xlsx`) Report Output Structure

When exported, the workbook must contain four cleanly styled tabs:

1. **Tab 1 — `Summary_KPIs`:**
   * Report Metadata (Vehicle, Date Range, Generated Timestamp, Settlement Model).
   * Financial Summary Table (Gross Cash, Gross Digital, Total Gross, Fuel Cost, App Commissions, Maintenance/Other, Operating Net Profit, Owner Net Share, Driver Share, Profit Margin %).
   * Operational Efficiency Table (Total Shifts, Total Hours, Total Distance, Avg Gross/Shift, Fuel Cost/km, Net Profit/km, Avg Fuel Price/Unit).
2. **Tab 2 — `Daily_Shifts`:**
   * Columns: `Shift ID`, `Date`, `Start Time`, `End Time`, `Hours`, `Start Odo`, `End Odo`, `Distance`, `Cash`, `Digital`, `Total Gross`, `Trips`, `Platform`, `Notes`.
   * Bottom row: Totals & Averages.
3. **Tab 3 — `Fuel_Logs`:**
   * Columns: `Date/Time`, `Odometer`, `Volume`, `Price/Unit`, `Total Cost`, `Full Tank`, `Paid By`, `Station`.
   * Bottom row: Total Cost, Total Volume, Avg Price/Unit.
4. **Tab 4 — `Expenses`:**
   * Columns: `Date/Time`, `Category`, `Description`, `Amount`, `Paid By`.
   * Bottom row: Total Expenses + Breakdown by Category.

---

## 6. Recommended Flutter Architecture & Packages (AI-Agent Optimized)

To maximize speed and code quality when working with **Google Antigravity** and **Gemini**, use mature, strongly typed, well-documented Flutter packages:

* **Architecture:** Clean Feature-First (`lib/features/shifts/`, `fuel/`, `expenses/`, `dashboard/`, `export/`, `settings/`) + `lib/core/database/`
* **Local Database:** `drift` (type-safe reactive SQLite for Dart—AI agents love it because compile-time SQL checks catch bugs instantly) or `sqflite` for ultra-simplicity.
* **State Management:** `flutter_riverpod` (clean, testable, zero boilerplate with `NotifierProvider`).
* **Navigation:** `go_router` (declarative navigation with bottom navigation shell).
* **Excel & CSV Generation:** `excel` (`.xlsx` multi-sheet creation) + `csv` + `path_provider`.
* **WhatsApp / Email Sharing:** `share_plus` (native OS share sheet with `XFile` attachments).
* **Charts:** `fl_chart` (clean Material 3 revenue vs. expense visuals).
* **Formatting & Dates:** `intl` (localized currency & dates).
* **Photos:** `image_picker` (with `imageQuality: 60` compression).