# Workside Software — Syncfusion Playwright Regression Report

**Assignment:** SF-QA-01R  
**Run date:** 2026-12-09  
**Overall acceptance:** PARTIAL — all nine app-local suites completed successfully. The consolidated local matrix has 16 passing tests and one license-dependent skip. Production read-only checks passed on four deployments; two configured URLs were unavailable, and three applications have no production URL recorded in inspected app docs/config.

## Summary

All nine identified web applications have an app-local Playwright suite or concrete local test command. Functional browser regressions were executed across every configured local suite. Tests were run against currently resolved Syncfusion versions; no Syncfusion version was changed.

Latest consolidated local run (`20261209-085947`): **17 tests executed, 16 passed, 0 failed, 1 skipped** (Route Logistics license-dependent check). Each of the nine configured repositories completed; the runner continued after every repository result.

Six read-only production attempts ran: Agave, RadiusIQ, SageSet, and Route Logistics passed their available read-only checks; Legends’ documented Netlify URL returned “Site not found”; Merxus’ configured `app.merxus.ai` hostname failed DNS resolution. SageSet and Route Logistics production checks confirmed a login redirect, so their authenticated Scheduler controls remain inaccessible without an existing test account. No production write request was sent.

## Repository results

| Application | Resolved Syncfusion versions | Application-local suite and command | Local execution | Production read-only execution | Commit |
|---|---|---|---:|---|---|
| Merxus Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/merxus-fixture.html`, `.jsx`, `merxus.spec.js`, `merxus.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1 attempted; failed before app load: `app.merxus.ai` DNS name not resolved | `4107931` pushed to `chore/syncfusion-35.1.37` |
| Legends Venue Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/legends-fixture.html`, `.jsx`, `legends.spec.js`, `legends.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1 attempted; documented Netlify URL returned “Site not found” | `916d460`, filter fix `b34a917`, pushed to `chore/syncfusion-35.1.37` |
| Agave Oak Web | Direct packages resolve `35.1.37` | `tests/e2e/syncfusion/agave-fixture.html`, `.jsx`, `agave.spec.js`, `agave.production.spec.js`; `npm run test:syncfusion` | 2/2 passed | 1/1 passed on `/availability` (read-only Scheduler navigation and resource filtering) | `ae1e57b`, filter fix `e8c37c2`, pushed to `chore/syncfusion-35.1.37` |
| RadiusIQ | Calendar/Scheduler direct packages resolve `35.1.37`; app runtime requires Node `22.22.3` | `apps/web/tests/syncfusion/local.spec.js`, `production.spec.js`, `fixture.js`; `npm test` from that directory | 2/2 passed under Node `22.22.3` | 1/1 passed against `https://radiusiq.ai`; synthetic API routes were intercepted | `dfd2b60` pushed to `main` |
| SageSet Web | Scheduler packages resolve `35.1.37` | `tests/e2e/syncfusion/sageset-fixture.html`, `.jsx`, `sageset.spec.js`, `sageset.production.spec.js`; `npm run test:syncfusion` | 1/1 passed | 1/1 passed as read-only login redirect to `/login`; dashboard requires authenticated member access | `b0a6d99` pushed to `chore/syncfusion-35.1.37` |
| Route Logistics | Installed packages resolve to `35.2.12`–`35.2.17`; intentionally retained | `tests/syncfusion/route-calendar.spec.js`, `route-calendar.production.spec.js`; `npm run test:syncfusion` (direct Vite fixture, no emulator wrapper) | 2 passed, 1 skipped (license assertion) | 1/1 passed as read-only login redirect to `/login`; calendar requires authorized account | `a61dbdf` pushed to `main` |
| Workside Logistics | Declared packages resolve to `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `scheduler.spec.js`; `npm run test:syncfusion` | 1/1 passed | Not run; no production URL established in inspected app config/docs | N/A — `worksideHost` has no Git metadata |
| Workside Signals | Grid and chart packages resolve to `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `syncfusion.spec.js`; `npm run test:syncfusion` | 3/3 passed | Not run; deployment guide contains setup instructions but no existing production URL | N/A — `web` has no Git metadata |
| RydeIQ Web | Resolved `ej2` `35.1.47`, React Inputs `35.1.43`, React Scheduler `35.1.46`; remaining direct packages resolve `35.1.37` | `tests/syncfusion/fixture.html`, `.jsx`, `syncfusion.spec.js`; nested `tests/syncfusion` package command `npm test` | 1/1 passed | Not run; no production URL established in inspected app config/docs | `64b8e19` Syncfusion setup and `ddcf776` app-local suite, both on `main` |

## Functional coverage executed

- **Merxus:** real restaurant bookings Scheduler appointment, next/previous/Today, Month/Agenda views; actual showings DataGrid rendering, sorting, search, paging, Excel export. The local tests use synthetic records and intercepted API calls.
- **Legends:** local Scheduler event rendering, date navigation/view switching, venue/resource filtering and mocked booking submission. Production attempt could not reach the configured hostname.
- **Agave Oak:** local Scheduler event/navigation and reservation date/time form controls. Production Scheduler loaded, navigated, switched views, and filtered resources without writes.
- **RadiusIQ:** real DataGrid synthetic rows, sort, pagination, search, details drawer, Excel filter and resize; production page provided rendered grid checks. New test routes intercept API calls so no remote data changes occur.
- **SageSet:** Scheduler appointment selection updates the workout detail view, print action, previous/next and Week/Agenda navigation. A confirmed issue was corrected: `readonly` made appointments disabled and prevented selecting the existing workout. The Scheduler remains edit-safe because the popup handler cancels edit dialogs.
- **Route Logistics:** actual Scheduler appointment rendering, date navigation and Day/Week/WorkWeek/Month/Agenda views, synthetic job details, plus existing license-gated check. The legacy `PW-THEME-04` timed out before calendar assertions because Firebase Auth emulator `127.0.0.1:9099` refused a connection while its fixture attempted `auth.createUser`; it had not reached login or the Syncfusion calendar. The legacy wrapper was not used this turn, no emulator was started, and the direct suite bypasses that wrapper.
- **Workside Signals:** actual Sensors and Alerts DataGrids with synthetic data; sorting, paging, search, sensor selection, Excel export, and populated Syncfusion time-series chart SVG.
- **Workside Logistics:** actual project Scheduler mounts with synthetic project data; the test covers rendered events, date navigation, and Week/Day/Month view changes.
- **RydeIQ:** nested app-local test package and synthetic Firestore fixture mount the real medical ride Scheduler; the passing test verifies two rendered appointments and Week view selection. The appointment detail interaction did not open its expected detail component in the fixture and is excluded from the passing coverage pending follow-up.

## Confirmed fixes and remaining blockers

- **SageSet:** removed the `readonly` setting that disabled existing appointments; local regression passed after the correction.
- **Workside Logistics:** repaired the test-only Vite/React fixture and stabilized its query mock; the Scheduler suite now passes without starting Firebase services.
- **Workside Signals:** changed sorting coverage to account for Syncfusion’s initial sort state; all three DataGrid/chart tests pass.
- **Merxus production:** configured origin `https://app.merxus.ai` is currently unresolvable (`ERR_NAME_NOT_RESOLVED`). No production control verification was possible. The test and JUnit evidence are retained; supply a reachable existing production hostname to rerun.
- **Legends production:** `https://legends-lounge-events.netlify.app` returned the host’s “Site not found” page. No live application was inspected; provide the correct existing deployment URL to rerun.
- **SageSet and Route Logistics production:** tests passed only the authenticated-route protection check. An authorized test account is needed to inspect the live Scheduler itself. No account or customer record was altered.
- **Workside Logistics local:** the fixture uses test-only aliases and JSX handling to mount the actual Scheduler without Firebase or emulator services. The latest regression passed.
- **RydeIQ local:** the fixture mounts and verifies rendering and Week view selection. Appointment selection did not expose the expected detail component; this behavior remains outside passing test coverage and should be investigated with the app’s normal runtime/integration setup.
- **Workside Logistics, Workside Signals, and RydeIQ production:** the checked-in deployment configuration does not identify a current production hostname. The next owner action is to provide/record the existing URLs in each app’s deployment docs/config; this is not a request to create deployments.
- Mutation checks for appointment create/edit/delete were not run: the tested production controls were either unavailable or explicitly read-only, and no isolated authorized production test records were identified.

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
- Existing owner-authored Merxus work-in-progress remains unstaged and uncommitted. Only the Syncfusion suite and its package entries were staged for commit `4107931`.
- RydeIQ Syncfusion setup and the app-local suite are on the existing `main` branch (`64b8e19`, `ddcf776`); no secondary branch remains.
- The two Workside directories have no Git metadata and therefore cannot be committed or pushed without changing their repository ownership/layout; no second repository was created.
- WorksideQA’s earlier unrelated Maestro/config/worktree changes remain untouched. Only the central runner and this report are intended central changes for this assignment.
