# Workside Software — Syncfusion Playwright Regression Report

**Assignment:** SF-QA-01F  
**Run date:** 2026-12-09  
**Overall acceptance:** PARTIAL — all nine app-local suites completed. The final consolidated run executed 18 tests: 17 passed, zero failed, and one license-dependent check was skipped. Functional coverage is recorded below; untested behaviors are not accepted by inference from rendering.

## Summary

All nine identified web applications have an app-local Playwright suite or concrete local test command. Functional browser regressions were executed across every configured local suite. Tests were run against currently resolved Syncfusion versions; no Syncfusion version was changed.

Latest consolidated local run (`20261209-101431`): **18 tests executed, 17 passed, 0 failed, 1 skipped** (Route Logistics license-dependent check). Each of the nine configured repositories completed; the runner continued after every repository result.

Six read-only production attempts ran: Agave, RadiusIQ, SageSet, and Route Logistics passed their available read-only checks; Legends’ documented Netlify URL returned “Site not found”; Merxus’ configured `app.merxus.ai` hostname failed DNS resolution. SageSet and Route Logistics production checks confirmed a login redirect, so their authenticated Scheduler controls remain inaccessible without an existing test account. No production write request was sent.

## Repository results

| Application | Resolved Syncfusion versions | Application-local suite and command | Local execution | Production read-only execution | Commit |
|---|---|---|---:|---|---|
| Merxus Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/merxus-fixture.html`, `.jsx`, `merxus.spec.js`, `merxus.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1 attempted; failed before app load: `app.merxus.ai` DNS name not resolved | `4c88c0b` pushed to `main` |
| Legends Venue Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/legends-fixture.html`, `.jsx`, `legends.spec.js`, `legends.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1 attempted; documented Netlify URL returned “Site not found” | `025bcb6` pushed to `main` |
| Agave Oak Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/agave-fixture.html`, `.jsx`, `agave.spec.js`, `agave.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1/1 passed on `/availability` (read-only Scheduler navigation and resource filtering) | `356dba2` pushed to `main` |
| RadiusIQ | Calendar/Scheduler direct packages resolve `35.1.37`; app runtime requires Node `22.22.3` | `apps/web/tests/syncfusion/local.spec.js`, `production.spec.js`, `fixture.js`; `npm test` from that directory | 2/2 passed under Node `22.22.3` | 1/1 passed against `https://radiusiq.ai`; synthetic API routes were intercepted | `8e32f8f` pushed to `main` |
| SageSet Web | Scheduler packages resolve `35.1.37` | `tests/e2e/syncfusion/sageset-fixture.html`, `.jsx`, `sageset.spec.js`, `sageset.production.spec.js`; `npm run test:syncfusion` | 1/1 passed | 1/1 passed as read-only login redirect to `/login`; dashboard requires authenticated member access | `b0a6d99` pushed to `chore/syncfusion-35.1.37` |
| Route Logistics | Installed packages resolve to `35.2.12`–`35.2.17`; intentionally retained | `tests/syncfusion/route-calendar.spec.js`, `route-calendar.production.spec.js`; `npm run test:syncfusion` (direct Vite fixture, no emulator wrapper) | 2 passed, 1 skipped (license assertion) | 1/1 passed as read-only login redirect to `/login`; calendar requires authorized account | `d9f3f38` pushed to `main` |
| Workside Logistics | Declared packages resolve to `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `scheduler.spec.js`; `npm run test:syncfusion` | 1/1 passed | Not run; no production URL established in inspected app config/docs | N/A — `worksideHost` has no Git metadata |
| Workside Signals | Grid and chart packages resolve to `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `syncfusion.spec.js`; `npm run test:syncfusion` | 3/3 passed | Not run; deployment guide contains setup instructions but no existing production URL | N/A — `web` has no Git metadata |
| RydeIQ Web | Resolved `ej2` `35.1.47`, React Inputs `35.1.43`, React Scheduler `35.1.46`; remaining direct packages resolve `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `syncfusion.spec.js`; nested `tests/syncfusion` package command `npm test` | 2/2 passed | Not run; no production URL established in inspected app config/docs | `c262b75` pushed to `main` |

## Functional coverage matrix

`PASS` means the application behavior was asserted in Playwright. `Not tested` means the feature exists or may be enabled but was not behaviorally verified. `Not applicable` means that feature is not enabled or implemented on the inspected surface. The Scheduler and grid checks use synthetic fixtures, mocked APIs, or the local Firestore mock; no operational records were changed.

### Scheduler

| Application | Previous / Next / Today | Enabled view switching | Appointment details | Create | Edit | Delete | Drag and drop | Resize | Resource assignment | Persistence |
|---|---|---|---|---|---|---|---|---|---|---|
| Merxus Web | PASS | PASS: Month, Agenda; Day/Week not tested | Not tested | Not applicable: editor is canceled | Not applicable: editor is canceled | Not applicable | Not applicable: not injected | Not applicable: not injected | Not applicable | Not applicable |
| Legends Venue Web | PASS | PASS: Month, Agenda; Day/Week not tested | Not tested | Not applicable in Scheduler; event request form tested | Not applicable: read-only calendar | Not applicable | Not applicable: read-only | Not applicable: read-only | Not tested: resource filter works; group placement not asserted | Not tested |
| Agave Oak Web | PASS | PASS: Month, Agenda; Day/Week not tested | Not tested | Not applicable in Scheduler; event request form tested | Not applicable: read-only calendar | Not applicable | Not applicable: read-only | Not applicable: read-only | Not tested: resource filter works; group placement not asserted | Not tested |
| SageSet Web | PASS | PASS: Week, Agenda; Day not tested | PASS: selection opens workout details | Not applicable: editor canceled | Not applicable: editor canceled | Not applicable | Not applicable: not injected | Not applicable: not injected | Not applicable | Not applicable |
| Route Logistics | PASS | PASS: Day, Week, WorkWeek, Month, Agenda | PASS: synthetic job details open and close | Not applicable: editor canceled | Not applicable: editor canceled | Not applicable | Not applicable: explicitly disabled | Not applicable: explicitly disabled | Not applicable | Not applicable |
| Workside Logistics | PASS | PASS: Day, Week, Month; WorkWeek/Agenda not tested | Not tested | Not applicable: Scheduler is read-only | Not applicable: Scheduler is read-only | Not applicable | Not applicable: read-only | Not applicable: read-only | Not applicable | Not tested |
| RydeIQ Web | PASS | PASS: Week; Day/WorkWeek/Month/Agenda not tested | PASS: intended user click opens ride details | PASS: synthetic ride created through the application form | PASS: synthetic status edit asserted against Firestore mock | Not applicable: no delete action in ride detail UI | Not tested | Not tested | Not applicable: no Scheduler resources configured | PASS: edit write asserted against Firestore mock |
| Workside Signals | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable |

### Calendar and date controls

| Application | Date selection | Month navigation | Year navigation | Date range selection | Form binding | Validation |
|---|---|---|---|---|---|---|
| Legends Venue Web | PASS | PASS | Not tested | Not applicable: single DatePicker | PASS: selected date/time values reach intercepted request | PASS: incomplete form remains disabled |
| Agave Oak Web | PASS | PASS | Not tested | Not applicable: single DatePicker | PASS: selected date/time values reach intercepted request | PASS: incomplete form remains disabled |
| Workside Logistics | Not tested | Not tested | Not tested | Not tested | Not tested | Not tested |
| RydeIQ Web | Not applicable: native `datetime-local`, not Syncfusion | Not applicable | Not applicable | Not applicable | PASS: native appointment value included in synthetic create | PASS: create validation is exercised through a valid submission only; invalid cases not tested |
| Other applications | Not applicable on inspected Syncfusion surface | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable |

### DataGrid

| Application | Sorting | Filtering | Searching | Pagination | Row selection | Editing | Export | Persistence |
|---|---|---|---|---|---|---|---|---|
| Merxus Web | PASS | PASS | PASS | PASS | Not applicable: no grid row selection configured | Not tested: custom Edit/Delete callbacks are not wired in fixture | PASS: Excel download | PASS: resized column width restored after reload |
| RadiusIQ | PASS | PASS | PASS | PASS | Not applicable: no row selection configured | Not applicable: Grid editing not enabled | Not applicable: no export configured | PASS: resized column width restored after reload |
| Workside Signals | PASS | PASS | PASS | PASS | PASS: selecting a sensor updates selected sensor ID | Not tested: optional Edit/Delete callbacks not supplied in fixture | PASS: Alerts grid export | PASS: resized sensor column restored after reload |
| Workside Logistics | Not tested | Not tested | Not tested | Not tested | Not tested | Not tested | Not tested | Not tested |
| Legends, Agave Oak, SageSet, Route Logistics, RydeIQ | Not applicable on inspected Syncfusion surface | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable |

### Corrections and remaining limitations

- **RydeIQ appointment detail defect corrected:** Syncfusion provides the clicked record through `args.event`; the handler read `args.data`, so selection supplied no ride to the detail modal. The test fixture had also replaced the actual detail modal, masking the interaction. The fix uses `args.event` (including array payloads), removes that modal stub, and Playwright now clicks the actual appointment, checks ride details, edits status, and asserts one Firestore update for the isolated fixture record.
- **RydeIQ creation:** the actual `CreateRideModal` is exercised with an isolated `addDoc` recorder and geocoding stub. Automatic driver notifications are disabled in the test.
- **Date navigation assertions:** “Today” tests now assert the Scheduler selected date equals the current date; the initial fixture date is not assumed to be today.
- **Grid filtering/persistence:** filter application is now asserted for Merxus, RadiusIQ, and Workside Signals. Column width persistence is asserted after reload for these grids.
- **Route Logistics license check:** the single skipped check requires `RL_BROWSER_CALENDAR_LICENSE_CONFIGURED=true` and an authorized browser calendar license. The test skipped before checking for a license banner. Owner action: configure the existing authorized license for the local test run if license verification is required. No license was purchased or exposed.
- **Production read-only checks:** Agave, RadiusIQ, SageSet, and Route Logistics were reachable and passed the available read-only checks. SageSet and Route Logistics redirected to login, so authenticated Scheduler controls remain unverified. Legends’ documented Netlify URL returned “Site not found”; Merxus’ configured `app.merxus.ai` failed DNS resolution. Workside Logistics, Workside Signals, and RydeIQ had no production hostname in inspected deployment docs/config. No deployments were made.
- **Untested essential Scheduler behaviors:** RydeIQ drag-and-drop and resizing remain untested even though the app injects those services. Other applications’ untested view variants, Scheduler persistence, and the Workside Logistics grid/date-picker surfaces remain explicitly marked above. No comprehensive functional acceptance is claimed.

## WorksideQA runner

Run all configured local suites from `C:\Users\sjroy\Source\WorksideQA`:

```powershell
.\scripts\run-syncfusion-regression.ps1
```

Run one repository independently, for example:

```powershell
.\scripts\run-syncfusion-regression.ps1 -Repository merxus-web
.\scripts\run-syncfusion-regression.ps1 -Repository workside-signals
```

Run configured production read-only suites:

```powershell
.\scripts\run-syncfusion-regression.ps1 -ProductionReadOnly
```

The runner records a JSON execution summary and JUnit-derived counts under `reports/syncfusion/`, continues after an individual failure, and exits nonzero when any configured suite fails. Repositories without a discovered production URL are reported as not configured in production mode. Application-specific test files, dependencies, and configuration remain in their app repositories. No existing Maestro command, configuration, or test was modified.

## Version and change-control notes

- Route Logistics remains on its installed `35.2.x` Syncfusion packages.
- RydeIQ remains on its installed later `35.1.x` patches.
- No Syncfusion dependency was downgraded or aligned across repositories.
- RadiusIQ tests were run using its existing required Node `22.22.3`; the global Node version was not changed.
- Validated app-local coverage commits were pushed to existing `main` branches: Merxus `4c88c0b`, Legends `025bcb6`, Agave Oak `356dba2`, RadiusIQ `8e32f8f`, Route Logistics `d9f3f38`, and RydeIQ `c262b75`.
- Existing owner-authored changes in Merxus, RadiusIQ, and other worktrees were left unstaged and uncommitted.
- Workside Logistics and Workside Signals have no Git metadata; their local test implementations remain in place and were not moved into another repository.
- The two Workside directories have no Git metadata and therefore cannot be committed or pushed without changing their repository ownership/layout; no second repository was created.
- WorksideQA’s earlier unrelated Maestro/config/worktree changes remain untouched. Only the central runner and this report are intended central changes for this assignment.
