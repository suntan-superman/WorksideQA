# ANYRYDE LIFECYCLE REGRESSION REPORT — QA-02

Executed December 10, 2026, Pacific time. Final WorksideQA run: `qa02-20261210-143543` (run directory uses UTC). **69 passed; 0 failed; 0 runner skips.** This is scoped regression coverage, not comprehensive commercial acceptance.

## Repeatable commands

From the existing WorksideQA repository:

```powershell
.\scripts\run-anyryde-regression.ps1
.\scripts\run-anyryde-regression.ps1 -Category payments
```

Categories: `core`, `bidding`, `payments`, `reservations`, `reliability`, `communications`, `administration`, or `all`. Payments and communications share a provider test file; core includes lifecycle bidding and reservation transitions. Category selection can therefore include related checks.

From `RydeIQ\rydeIQWeb`, the same application runner is available at `scripts\run-anyryde-regression.ps1`. It accepts `-FunctionsRoot` and `-OutputDirectory`. The canonical backend defaults to the existing `RydeIQFunctions\functions` directory. Tests fail rather than silently switch to a mobile backend copy when that directory is absent.

Read-only existing Stripe evidence, using the owner's existing gcloud authorization:

```powershell
.\scripts\verify-anyryde-sandbox.ps1 -ReportFile .\test-results\anyryde\sandbox-evidence.json
```

The ordinary regression command does not require cloud credentials, call Stripe, send push, call telephone numbers, create accounts, start emulators, or modify production. JUnit XML, Jest JSON, Playwright logs and a consolidated JSON/Markdown summary are generated under WorksideQA `reports\anyryde\<run>` and are excluded from Git. Existing Playwright/Vite dependencies under the application's Syncfusion tests are reused; no dependencies were added. Existing Maestro and Syncfusion commands were not altered.

## Actual final results

| Category | Passed | Failed | Skipped | Execution |
|---|---:|---:|---:|---|
| Core transportation | 7 | 0 | 0 | Actual canonical lifecycle functions, in-memory transactional fixture |
| Bidding | 6 | 0 | 0 | Existing pricing/fee tests and automatic invitation restrictions |
| Providers and communications | 9 | 0 | 0 | Stripe, Twilio, Monitoring and push mocks; actual handler code |
| Reservations | 5 | 0 | 0 | Existing notice, conflict, checkpoints and readiness tests |
| Reliability | 4 | 0 | 0 | Reused ratings, release and moderation tests |
| Administration | 18 | 0 | 0 | OPS-03, FIN-02, RISK-01 and MKT-02 fixtures |
| Economics and Maps | 14 | 0 | 0 | Existing deterministic provider/unit tests |
| Web administration calculations | 4 | 0 | 0 | Existing Jest planning and recruitment tests |
| Browser administration | 2 | 0 | 0 | Playwright, actual React components, isolated services |
| **Total** | **69** | **0** | **0** | |

Existing canonical backend baseline was also executed before extension: 40 passed. Existing fee policy, economics, Maps, fuel cache, notification, reservation, financial reconciliation, insurance exposure and marketing tests were reused. Rating and automatic-price backend tests were copied from existing backend copies and redirected to the canonical functions; neither mobile repository was edited.

## Coverage and methodology

- **Lifecycle:** eligible invitations, competing driver-controlled offers, one winning award under competing fixture calls, invalid transition rejection, offline prevention during an active ride, approach/arrival/start/completion, authoritative payment/earnings/fee amounts, exactly one earnings record, unsuccessful bidder outcome, identical completion replay and rejection of a new completion attempt. Receipt financial inputs are checked; the native receipt screen is not exercised.
- **Bidding:** matching/countering a rider-proposed fare, stale revisions, withdrawn/expired offers, declined payment without award, minimum/floor/rounding/profitability, opt-in, pickup/trip restrictions, and invitation replay. Automatic restriction decisions are checked with mocked route data. A full successful automatic offer followed by a production award is not represented as provider verification.
- **Cancellation:** participant attribution, safety exemptions, invitation decline distinct from cancellation, pre-award withdrawal, reported versus confirmed no-show, and replay fingerprint protection. No new cancellation policy was added.
- **Ratings:** completed versus cancelled ride eligibility, authorized participants, duplicate rejection, privacy before both submissions, both-submitted release, deterministic seven-day release, aggregates, moderation audit/exclusion/restoration, and no fabricated rating for a new account.
- **Reservations:** notice/horizon, conflicts, Pacific DST display, checkpoint/readiness classification, reconfirmation, early-start rejection, driver inability, administrator replacement solicitation, explicit approval of changed fare, replacement completion and exactly one replacement earning. Stripe replacement mocks verify old hold release before new authorization, correct destination account, replay, unready driver rejection, release failure, and action-required state after replacement authorization failure.
- **Payments:** mock capture idempotency key stability, preserved fee snapshot, processing fee storage, transfer identifier storage, voiding uncaptured authorization, refund request with transfer/application-fee reversal flags, signed/unsigned webhook handling, event-ID replay, and protection from an old cancelled PaymentIntent overwriting replacement reconciliation. A mocked idempotency response is not evidence of Stripe executing a new capture or reversal.
- **Communications:** ride-associated messages in both directions, outsider rejection, active-window closure, message deduplication, administrator recipient filtering and send deduplication, and backend-selected telephone numbers ignoring arbitrary dialing input. No actual call or push was sent.
- **OPS-03:** exception classification, no input mutation, configured spike threshold, same-bucket alert deduplication, unavailable metric response and administrator boundary. Monitoring input is mocked; no artificial traffic spike was generated.
- **FIN-02:** bookings versus platform revenue, captured-only totals, partial/full refund fee allocation, missing expense values, duplicate settlements/intents, earning/fare discrepancies, planning and zero/negative break-even margin.
- **RISK-01:** clipped and unioned provider intervals, future-reservation award exclusion, missing historical measurements, estimated versus measured mileage, simulation/sandbox separation, simulation override distinct from credential approval, and report privacy.
- **MKT-02:** generated internal URLs, reserved/external redirect rejection, inactive Tim campaign, duplicate attribution, initial versus latest source, original consent, archive/restore, synthetic exclusion, geography and consent-aware CSV. Browser checks exercise actual archive controls and CSV content.

The transactional fixture snapshots values at read time, rolls back rejected operations, and serializes competing transactions. It verifies application business guards; it does not simulate Firestore infrastructure contention/retry scheduling or prove production isolation under load. External fetch is disabled by default in fixture runs; specific provider tests install deterministic responses. Runs are bounded and carry unique QA-02 artifact IDs. Fixed test record IDs exist only in process memory; they are never written to Firebase.

## Actual Stripe sandbox evidence (read-only)

Verified at `2026-12-10T14:34:47Z` against Stripe and the existing ride/payment/earnings records. No new PaymentIntent, charge, refund, transfer, connected account or payout was created.

| Existing ride | PaymentIntent | Charge | Transfer | Captured | Platform fee | Driver compensation in ledger | Processing fee |
|---|---|---|---|---:|---:|---:|---:|
| `bid02stripemxcnlpzr` | `pi_3Ujrhu1Zrio8XYGp0FDRUgzL` | `ch_3Ujrhu1Zrio8XYGp0S07Klpz` | `tr_3Ujrhu1Zrio8XYGp06qSRANF` | $20.00 | $3.00 | $17.00 | $0.88 |
| `sch02rmxckz06g` | `pi_3Ujqa21Zrio8XYGp1quLrYHv` | `ch_3Ujqa21Zrio8XYGp1ex7wb9e` | `tr_3Ujqa21Zrio8XYGp14EDoPpt` | $21.00 | $3.15 | $17.85 | $0.91 |

Both matched accepted fares, captured payment records, driver earnings, Stripe amounts, platform fees and processing expenses. Existing transfer amounts were $20.00 and $21.00; destination charges transfer gross value and apply the platform application fee separately. These transfers are not bank payouts. Both existing charges have zero refunded/reversed amount. Ten signed webhook event records were present. This run did not request a fresh Stripe webhook delivery, issue an actual refund/reversal or verify a new bank payout.

## Production protection and costs

No production ride lifecycle was started: the owner is actively testing devices, and isolated fixtures cover the relevant business transitions without interfering. No owner history or operational record was modified or deleted. Production verification was bounded GET requests to existing Firestore and Stripe records plus access to the existing sandbox secret. No new paid services, calls, SMS, push traffic, Maps requests, artificial GPS events or payment transactions were generated. Ordinary existing cloud read/Secret Manager usage can still appear in project usage; no monetary transaction or provider call charge was incurred by the deterministic suite.

## Defects and corrections

No confirmed application defect was found in the executed cases. Initial failures in the new test adapter were corrected to model immutable Firestore snapshots and complete trigger inputs; these were fixture defects, not application defects. No application source correction or Firebase/Netlify deployment was required. QA-02 changes consist of tests, local runners, WorksideQA registration and reporting only.

## Remaining limits and owner acceptance

Zero runner skips does not mean every possible acceptance scenario was executed. Remaining items include real Firestore contention behavior; full production automatic-bid success/withdrawal race handling; every authorization expiry/retry combination; successful new Stripe refunds, transfer reversals and payout reconciliation; fresh signed provider webhook delivery; and complete authenticated production administrator navigation. Commercial financial/reliability activity was not created or tested; commercial registration and live payments remain disabled. There is no claim of commercial launch approval.

Physical-device acceptance remains with the owner: notification sound and visibility, background delivery, speech and microphone permissions, keyboard/safe-area layout, location updates, active-ride map presentation, real call audio, and native payment UI. Maestro was not invoked because this assignment excludes mobile changes, native builds and emulators and the owner is actively using the devices.

Tests remain in the AnyRyde web repository and target the canonical backend. WorksideQA coordinates execution and stores consolidated artifacts without taking a runtime application dependency. Commit identifiers are supplied with the delivery; unrelated WorksideQA working-tree edits are preserved.
