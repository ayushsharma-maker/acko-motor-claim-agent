# One-pager: Acko motor claim voice agent

**What it is:** an inbound voice agent on Bolna that speaks English and Hindi and follows the caller's language. It verifies a motor policy, then registers a new claim (FNOL) or reads an existing claim's status, next step and missing documents. It transfers to a human for an injury, a dispute, two failed identity checks or a tool failure. Data comes from the Mesa sandbox API (mock Acko data).

## Files (this repo)
| What | Where |
|---|---|
| System prompt + welcome message | `prompt/system_prompt.md`, `prompt/welcome_message.txt` |
| Tool JSON (Bolna custom functions) | `tools/verify_policy.json`, `tools/get_claim_status.json`, `tools/file_claim.json` (class key replaced by a placeholder; `scripts/build_tools.sh` makes paste-ready copies locally) |
| Human handoff | `tools/transfer_call.md` (Bolna Transfer Call) |
| Eval set (25 cases) | `eval/eval_set.md`, `eval/eval_set.csv` |
| Test log | `eval/test_log.md` (voice calls), `eval/api_smoke_results.md` (API, 18/18 pass) |
| Setup steps | `docs/bolna_setup.md` |
| Deck source | `deck/project/` |

## Tools
| Tool | Method + path | When |
|---|---|---|
| verify_policy | GET /v1/insurance/policies?policy_number&dob | First, once the caller gives the policy number and DOB |
| get_claim_status | GET /v1/insurance/claims?claim_id | A verified caller asks about a claim. The agent checks that `policy_number` matches the verified policy before reading it out. |
| file_claim | POST /v1/insurance/claims {policy_number, incident_date, damage_type, description} | Active policy only. After a read-back of all four and a clear yes. Once per incident. |
| Transfer Call | Bolna built-in | Injury, dispute, 2 failed checks, a tool failure, or the caller asks for a human |

## Guardrails (enforced in the prompt, checked by the eval set)
1. Share nothing before `verified: true`. Transfer after 2 failed checks (eval 4, 5, X1).
2. Read back all 4 details. File only on a clear yes. A correction means a full new read-back (eval 1, 9, X3).
3. One file_claim per incident: the duplicate guard (X2). The sandbox also returns the same ID for identical input.
4. Ownership check on every claim read (eval 8).
5. Never an amount, approval or invented data. Speak the API's `message` (eval 3, 7, 12, X5).
6. Map damage words to the 6 allowed types. Reject future dates (eval 10, 11).
7. Read IDs one character at a time, in both languages (eval 1, 15).
8. Fixed failure line plus an offer of a human for 401/5xx/timeout (eval 16). Wait quietly after the pre-call message (eval 17).

## Sandbox facts we verified (23 Dec 2026)
- `POL-` and `CLM-` prefixes are optional.
- DOB must be in YYYY-MM-DD format, or the API returns 422.
- A future incident date returns 422 (the sandbox's "today" is 2026-12-23).
- A lapsed policy still verifies (with `policy_status: lapsed`). file_claim returns 409 for it.
- Filed claims are not stored, so a status lookup on a new ID returns 404. The prompt handles this.
- API latency: median 0.22 s, worst 0.35 s.

## Cost and latency (summary; details in `docs/business_case.md`)
| | Value |
|---|---|
| Voice agent cost per minute | about ₹6.5 (Bolna standard ₹5.52/min + telephony about ₹1) |
| Blended cost per call | ₹56, vs about ₹120 for a human (estimates) |
| Saving | ₹6.4 lakh/month at 10k calls (estimate) |
| End-to-end turn latency | from Bolna call history (see test log) |
