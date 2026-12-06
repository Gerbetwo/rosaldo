# RodaSaldo Agent Engineering Governance

> Project: **RodaSaldo** (`com.rodasaldo.app`)  
> Purpose: Offline-first financial ledger and profitability tracker for ride-hailing drivers and vehicle owners.  
> Canonical Requirements: [REQUIREMENTS.md](REQUIREMENTS.md) (referenced in [docs/REQUIREMENTS.md](docs/REQUIREMENTS.md)).

## Non-Negotiable Engineering Rules

1. **Financial Precision Rule:**
   - **NEVER** use `double` for stored monetary values.
   - Store all monetary amounts as integer minor units (e.g., `int amountMinorUnits` or whole COP integers) in domain models and Drift SQLite columns.
   - Compute ratios, percentages, averages, and unit-economic KPIs (`profit/km`, `cost/km`, `fuel efficiency`, margin `%`) **only** at presentation or report-generation time.

2. **Offline-First Rule:**
   - Zero mandatory cloud dependencies, remote auth, or login walls.
   - Every CRUD action (shifts, fuel refills, categorized expenses, settings) must persist immediately to local SQLite via **Drift** (`AppDatabase`).
   - Connectivity is only required when the user explicitly triggers OS sharing (WhatsApp, Email, Google Drive) via `share_plus`.

3. **Speed-of-Entry UX Rule:**
   - Logging a fuel stop or work shift must take **<= 15 seconds** (target <= 4 taps).
   - Provide large one-handed touch targets (`>= 48 x 48 dp`), numeric keyboard auto-focus on money/odometer inputs, sensible defaults (e.g., pre-filling starting odometer from last closing odometer), and high-contrast Material 3 Dark/Light themes for night and daylight driving.

4. **Architecture Rule:**
   - Follow strict **feature-first clean layering** under `lib/features/<feature>/`:
     - `data/` — Drift DAOs/datasources, DTO mappers, repository implementations
     - `domain/` — immutable domain entities, repository interfaces, pure financial/KPI calculators
     - `presentation/` — Riverpod `Notifier`/`AsyncNotifier` controllers and lean UI widgets
   - Shared infrastructure lives under `lib/core/` (`database/`, `theme/`, `utils/`, `router/`).
   - **UI widgets must NEVER query Drift (`AppDatabase`) directly.** All reads and writes go through Riverpod providers and repositories.

5. **Verification Gate Rule:**
   - After every code change, run:
     - `dart format .`
     - `dart analyze` (0 errors, 0 warnings)
     - `flutter test` (all tests passing)
   - Use the project's **Dart MCP server** tools (`.agents/mcp_config.json`) alongside CLI verification before claiming any task is complete.
   - Whenever Drift tables or generated files change, run `dart run build_runner build` before running the verification gate.

## Project Directory Map

- `lib/core/database/` — Drift SQLite setup (`AppDatabase`) and Riverpod database provider
- `lib/core/theme/` — Material 3 high-contrast daylight & night-driving themes
- `lib/core/utils/` — Integer currency formatting (`CurrencyFormatter`) and date helpers (`DateHelpers`)
- `lib/core/router/` — `GoRouter` declarative navigation shell
- `lib/features/dashboard/` — Profitability KPIs (net profit, profit/km, cost/km, fuel efficiency)
- `lib/features/shifts/` — Work shift start/end, odometer & earnings logging
- `lib/features/expenses/` — Fuel refills and categorized operational/maintenance expenses
- `lib/features/export/` — 4-sheet `.xlsx` generation & WhatsApp/Email native sharing
- `lib/features/settings/` — Vehicle profile, owner/driver settlement rules, currency config
