# Workside Software — Syncfusion 35.1.37 Regression Report

**Assignment:** SF-QA-01
**Run date:** 2026-12-09
**Overall acceptance:** PARTIAL
**Scope:** existing WorksideQA plus applicable Syncfusion web applications found in `C:\Users\sjroy\Source`.

## Summary

Nine web applications contain direct Syncfusion imports. Installed versions were inspected from each app's local `node_modules`; six resolve all declared Syncfusion packages to 35.1.37, Route Logistics resolves several packages to 35.2.x, and RydeIQ resolves several packages to later 35.1.x patches. No dependency changes were made.

Only Route Logistics has an installed Playwright browser runner. Its existing Chromium smoke run completed 18 tests: **15 passed and 3 failed**. The failures were in invoice, marketing homepage and CMS workflows; they do not exercise Syncfusion controls. The separate Syncfusion calendar theme test failed before its widget assertions because its customer-data response did not arrive. A later retry was blocked because port 8080 remained occupied by the emulator process.

RadiusIQ has a repository-local Puppeteer Syncfusion certification script, not Playwright. It stopped before browser launch because the script requires Node `v22.22.3`, while this environment provides Node `v24.22.1` (the installed Node 22 options are `22.12.0` and `22.9.0`). Seven other app repositories have no Syncfusion Playwright command/configuration. Production read-only verification was not run. No Syncfusion functional defect has been confirmed by the executed tests.

## Repository inventory and installed versions

| Repository / application | Production URL | Syncfusion packages / resolved versions | Controls and pages found | Existing browser coverage |
|---|---|---|---|---|
| `Merxus/web` — Merxus | Not established from inspected local deployment config | `ej2-base`, `buttons`, `calendars`, `data`, `dropdowns`, `grids`, `inputs`, `navigations`, `popups`, `ej2-react-grids`, `ej2-react-schedule`, `splitbuttons`, `tailwind-theme`: all declared and installed `35.1.37` | Scheduler: restaurant bookings and reservation calendar. Grids: tenant/admin tables, showings, reservations and orders. | No Playwright configuration or Syncfusion browser suite found. Existing Puppeteer dependency is installed, but no Syncfusion certifier was found. |
| `Merxus/legends-venue-web` — Legends venue site | Not established from inspected local deployment config | `ej2-base`, `buttons`, `calendars`, `data`, `dropdowns`, `inputs`, `lists`, `material-theme`, `navigations`, `popups`, `ej2-react-calendars`, `ej2-react-schedule`: all `35.1.37` | Venue availability scheduler; event request DatePicker and TimePicker. | No Playwright configuration or Syncfusion browser suite found. |
| `Merxus/agave-oak-web` — Agave Oak venue site | Not established from inspected local deployment config | Same package family as Legends Venue, all `35.1.37` | Venue availability scheduler; event request DatePicker and TimePicker. | No Playwright configuration or Syncfusion browser suite found. |
| `RadiusIQ/apps/web` — RadiusIQ | `https://radiusiq.ai` (documented in app release checks) | `ej2-base`, `buttons`, `calendars`, `data`, `dropdowns`, `grids`, `inputs`, `navigations`, `popups`, `ej2-react-grids`, `ej2-react-schedule`, `splitbuttons`, `tailwind-theme`: all `35.1.37` | DataGrid in the web application entry point. A scheduler package is installed but no scheduler import/use was found in the inspected application source. | Existing uncommitted `tests/certify-syncfusion.mjs` uses Puppeteer and synthetic intercepted API data. Blocked before launch by its strict Node version assertion. No Playwright config found. |
| `SageSet/web` — SageSet | Not established from inspected local deployment config | `ej2-base`, `buttons`, `calendars`, `dropdowns`, `inputs`, `navigations`, `popups`, `ej2-react-schedule`, `tailwind-theme`: all `35.1.37` | Scheduler on `DashboardPage`. | No Playwright configuration or Syncfusion browser suite found. Existing Puppeteer dependency is present. |
| `routeLogistics/routeLogisticsWeb` — Route Logistics | Not established from inspected local deployment config | Declared ranges include `ej2-base`, `ej2-data`, `ej2-react-calendars`, `ej2-react-schedule` as `^35.1.37`; installed versions are `35.2.15`, `35.2.12`, `35.2.17`, `35.2.17`; `ej2-tailwind3-theme` is declared/resolved `35.2.17`. | Syncfusion Scheduler on `CalendarPage`; date popup/calendar theme workflow. No Syncfusion DataGrid import found. | Existing Playwright `1.65.1` at the repository root; browser config includes Chromium, Firefox and WebKit. Only Chromium was run. `tests/browser/theme.spec.js` contains `PW-THEME-04`; it skips if the legitimate Syncfusion calendar license is not configured. |
| `WorksideLogistics/worksideHost` — Workside Logistics | Not established from inspected local deployment config | Installed declared Syncfusion packages resolve to `35.1.37`: base/buttons/calendars/data/dropdowns/grids/inputs/material-theme/navigations/popups/react-calendars/react-charts/react-dropdowns/react-grids/react-inputs/react-navigations/react-popups/react-richtexteditor/react-schedule/splitbuttons/treegrid. | Scheduler; Grids; DatePicker, DropDownList, NumericTextBox; tabs, tree views, tooltips and RichTextEditor across scheduling, projects, requests, products, firms and contacts. | No Playwright configuration or Syncfusion browser suite found. `worksideHost` is not itself a Git repository. |
| `WorksideSignals/web` — Workside Signals | Not established from inspected local deployment config | `ej2`, `ej2-base`, `ej2-data`, `ej2-react-buttons`, `ej2-react-charts`, `ej2-react-grids`: all `35.1.37` | DataGrids in `SensorsGrid` and `AlertsGrid`; date/time series chart in `TimeSeriesChart`. | Vitest is installed for component/unit testing; no Playwright config or Syncfusion browser suite found. `web` is not itself a Git repository. |
| `RydeIQ/rydeIQWeb` — RydeIQ web | Not established from inspected local deployment config | Declared `~35.1.37`; installed `ej2` `35.1.47`, `ej2-react-inputs` `35.1.43`, `ej2-react-schedule` `35.1.46`; other direct packages resolve `35.1.37`. | Medical ride Scheduler and Syncfusion input controls. | No Playwright configuration or Syncfusion browser suite found. |

## Consolidated control comparison

| Application | Scheduler | Calendar / date controls | DataGrid | Other Syncfusion controls | Responsive / theme coverage | Browser coverage | Local functional status | Production verification | Remaining defects / gaps |
|---|---|---|---|---|---|---|---|---|---|
| Merxus Web | Used | Present via scheduler | Used | Dropdowns, navigation, buttons | Not verified | None | PARTIAL | Not run | No repeatable Syncfusion browser suite. |
| Legends Venue Web | Used | DatePicker and TimePicker | Not found | Dropdown/list/navigation controls | Not verified | None | PARTIAL | Not run | No repeatable Syncfusion browser suite. |
| Agave Oak Web | Used | DatePicker and TimePicker | Not found | Dropdown/list/navigation controls | Not verified | None | PARTIAL | Not run | No repeatable Syncfusion browser suite. |
| RadiusIQ | Package installed; source use not found | Package installed; source use not found | Used | Package families include inputs, dropdowns, navigation and buttons | Existing certifier includes desktop grid fixture; execution blocked | Puppeteer script only; run blocked | BLOCKED | Not run | Required Node `22.22.3` unavailable; replace with a compatible documented runtime or remove an unjustified exact-version assertion in that repo. No Playwright suite. |
| SageSet | Used | Scheduler date navigation | Not found | Navigation, dropdown/input controls | Not verified | None | PARTIAL | Not run | No repeatable Syncfusion browser suite. |
| Route Logistics | Used | Calendar popup | Not found | — | Existing PW-THEME-04 checks calendar colors/date popup; license-dependent | Chromium run; Firefox/WebKit not executed | PARTIAL | Not run | Installed Syncfusion versions do not equal target 35.1.37; see version findings. Existing broader smoke has three non-Syncfusion failures. |
| Workside Logistics | Used | DatePicker in edit forms | Used | Dropdowns, NumericTextBox, tabs/tree/tooltips/RichTextEditor/charts | Not verified | None | PARTIAL | Not run | No repeatable Syncfusion browser suite. |
| Workside Signals | Not found | Not found | Used | Charts and buttons | Not verified | Vitest only; no browser run | PARTIAL | Not run | No Playwright browser suite. |
| RydeIQ Web | Used | Scheduler/date-time behavior | Not found | Input controls | Not verified | None | PARTIAL | Not run | Installed package patches do not exactly match 35.1.37. No Playwright browser suite. |

## Execution results

### Route Logistics existing browser smoke

- Command: `node scripts/run-browser-tests.js --grep @smoke` (through the repository's existing isolated emulator runner).
- Result: 18 Chromium tests, 15 passed, 3 failed, in 4.1 minutes.
- Failures: `PW-INVOICE-01` (expected approved estimate version not visible), `PW-MARKETING-01`, and `PW-CMS-05` (CMS publication/archive assertion). These are existing non-Syncfusion test failures; they were not changed as part of SF-QA-01.
- `PW-SYNC-01`, which preserves a scheduling draft through a workflow refresh, passed. It is a scheduling workflow test but does not establish full Syncfusion Scheduler control regression coverage.
- Existing HTML report: `C:\Users\sjroy\Source\routeLogistics\playwright-report\index.html`. Failure traces are in that repository's ignored `test-results` directory.
- Runtime warning: Functions emulator requested Node 22 but used host Node 24. The browser suite ran; this mismatch is recorded for follow-up.

### RadiusIQ local certifier

- Command: `node tests/certify-syncfusion.mjs` from `RadiusIQ/apps/web`.
- Result: BLOCKED before browser launch. It asserts `process.version === 'v22.22.3'`; runtime was `v24.22.1`.
- The script uses Puppeteer, synthetic fixture data and intercepted backend calls. Its existing owner working-tree changes were preserved.

### Focused Route Logistics calendar test

- Command: `node scripts/run-browser-tests.js --grep PW-THEME-04`.
- Result: **failed before Syncfusion assertions**. The test timed out after 60 seconds waiting for the `/rlReadWorkspace` customer response after selecting Calendar. This establishes an existing test/app data-load failure, not a Syncfusion control regression.
- The existing test skips unless `RL_BROWSER_CALENDAR_LICENSE_CONFIGURED=true`; it explicitly requires the authorized Syncfusion client license and must not bypass the vendor banner. The run reached the test body and failed while waiting for customer data, so no license skip or widget visual assertions were recorded. Trace and screenshot are in `C:\Users\sjroy\Source\routeLogistics\test-results\theme-PW-THEME-04-calendar-245e2-thout-changing-appointments-chromium`.

### Other repositories

No app-local Syncfusion regression command was present for Merxus Web, Legends Venue Web, Agave Oak Web, SageSet Web, Workside Logistics, Workside Signals or RydeIQ Web. Their application dependencies/configurations were not changed. Their cases remain NOT CONFIGURED, not passed.

## Test isolation note

The Route Logistics browser wrapper automatically started Firebase emulators during the test attempts. That conflicts with the assignment's explicit no-emulator constraint. The remaining Java emulator process from our focused attempt was stopped, and no emulator listeners remained afterward. To keep future coordinated runs within the constraint, Route Logistics is registered as `BLOCKED` in the PowerShell runner rather than invoking that wrapper. No further emulator-based tests should run for SF-QA-01.

## Version findings

- Exact installed 35.1.37: Merxus Web, Legends Venue Web, Agave Oak Web, RadiusIQ, SageSet, Workside Logistics and Workside Signals.
- Route Logistics: version ranges beginning `^35.1.37` resolved to 35.2.12–35.2.17. The theme package is explicitly 35.2.17.
- RydeIQ Web: `~35.1.37` ranges resolved to 35.1.43–35.1.47 for three packages.
- No package was upgraded or downgraded. Range and lockfile alignment should be decided by the owning repository after confirming the intended deployment contents.

## WorksideQA changes and command

WorksideQA now contains a cross-repository PowerShell runner and shared standard:

```powershell
.\scripts\run-syncfusion-regression.ps1
.\scripts\run-syncfusion-regression.ps1 -Repository route-logistics
.\scripts\run-syncfusion-regression.ps1 -Repository radiusiq
```

The runner executes registered app-local suites independently, records unconfigured repositories as `NOT CONFIGURED`, continues after individual failures, and writes sanitized machine-readable run records under `reports/syncfusion/`. Latest all-repository run: `reports/syncfusion/run-20261209-001842.json` — RadiusIQ FAIL (Node version assertion), Route Logistics BLOCKED (the existing browser wrapper starts an emulator), and seven repositories NOT CONFIGURED. It visited all nine targets and exited nonzero. It does not add application source, app dependencies or app configuration to WorksideQA. The consolidated acceptance remains PARTIAL until each applicable repository has permanent functional regression tests and production read-only verification is completed.

## Commit and branch status

No application repository files were changed or committed. Existing owner changes in Merxus Web, Legends Venue Web, RadiusIQ and WorksideQA were preserved. Status was inspected before any app changes; no app changes were needed for this central orchestration/report step.

| Repository | Branch / HEAD before this report | Remote synchronization / local state |
|---|---|---|
| Merxus Web | `chore/syncfusion-35.1.37` / `d6358aa` | No upstream status reported; pre-existing modified and untracked owner files. |
| Legends Venue Web | `chore/syncfusion-35.1.37` / `8477405` | No upstream status reported; pre-existing untracked `docs/AI Prompt.md`. |
| Agave Oak Web | `chore/syncfusion-35.1.37` / `0a4a06d` | No upstream status reported; working tree clean. |
| RadiusIQ | `main` / `7c343e0` | `ahead 1` of `origin/main`; pre-existing modified and untracked owner files, including the certifier executed above. |
| SageSet Web | `chore/syncfusion-35.1.37` / `497b893` | No upstream status reported; working tree clean. |
| Route Logistics | `main` / `b4baee9` | Synchronized with `origin/main`; local test artifacts are ignored. |
| Workside Logistics | N/A | No Git metadata at `WorksideLogistics` or `worksideHost`. |
| Workside Signals | N/A | No Git metadata at `WorksideSignals` or `web`. |
| RydeIQ Web | `syncfusion-35.1.37` / `64b8e19` | No upstream status reported; working tree clean. |
| WorksideQA | `main` / `e513c2a` | Synchronized with `origin/main` before these edits; pre-existing mobile/config changes remain unstaged and untouched. |

The WorksideQA runner, standards, README section and initial report were committed on `main` as `6200836` and pushed to `origin/main`. Subsequent report corrections are committed and pushed separately.
