# AnyRyde QA

AnyRyde includes mobile-first rider and driver workflow QA targets.


## QA-02 transportation lifecycle regression

Run from WorksideQA: `.\scripts\run-anyryde-regression.ps1` or `npm run qa:anyryde:regression`.
Select `-Category core`, `bidding`, `payments`, `reservations`, `reliability`, `communications` or `administration` for a focused run.
The runner delegates to AnyRyde's existing web repository and canonical Functions source, then consolidates Node/Jest/Playwright results under `reports/anyryde/<run>`.
It does not use the older smoke workflow's Firebase settings, start emulators, touch owner accounts, invoke Maestro, or create production transactions.
Application-specific tests remain in `RydeIQ/rydeIQWeb/tests/regression`; existing backend tests remain in the canonical Functions directory.
Read-only existing Stripe evidence can be refreshed explicitly with `RydeIQ/rydeIQWeb/scripts/verify-anyryde-sandbox.ps1` using existing authorized gcloud credentials.
See `reports/ANYRYDE_LIFECYCLE_REGRESSION_REPORT.md` for actual results and remaining acceptance limits.
