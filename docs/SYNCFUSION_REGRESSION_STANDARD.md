# Syncfusion regression testing standard

## Scope

Apply functional regression testing to each Workside web application that
actually imports Syncfusion controls. Keep the app's browser dependencies,
Playwright configuration, test fixtures, and feature tests in that application
repository. WorksideQA owns the cross-repository entry point, shared reporting,
and this standard only.

## Required checks

For each used control, validate rendered data and one meaningful user action:

- Scheduler: initial data, enabled views, date navigation, and safe isolated
  create/edit/move/delete workflows where the app supports mutations.
- Calendar and date/time controls: popup, navigation, selection, formatting,
  bounds, and form binding as applicable.
- DataGrid: loaded rows, sorting, filtering/search, paging, and supported edit
  operations; verify resulting data, not only control chrome.
- Other controls: cover the user workflow that depends on them.

Capture browser errors and licensing warnings. Test desktop and narrow viewports
where controls are used. Keep production checks read-only. Mutation tests may
use only uniquely identified test records and may clean up only records they
created.

Use semantic Playwright locators and web-first assertions. Avoid generated IDs,
coordinate clicks, arbitrary sleeps, global error suppression, and baselines
that are auto-approved. Do not increase retries/timeouts to conceal failures.

## Cross-repository execution

Run `scripts/run-syncfusion-regression.ps1` from WorksideQA. Register an app's
existing local Syncfusion suite in that script only after the app repository
has a repeatable command. Run one app with `-Repository <key>` when isolating a
failure. The runner records unconfigured suites as `NOT CONFIGURED`, continues
past failures, and stores machine-readable run files in `reports/syncfusion/`.
The app's own HTML report remains in that app repository's standard
Playwright output directory.

## Version and ownership rules

Check both declared and lockfile/installed Syncfusion versions. Report
inconsistencies without upgrading or downgrading packages unless a reproduced
Syncfusion defect establishes the need. Preserve existing working-tree changes.
Never copy app source or centralize app dependencies in WorksideQA.
