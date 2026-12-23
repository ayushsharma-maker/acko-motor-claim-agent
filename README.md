# Acko Motor Claim Voice Agent (Mesa MRS #4)

**Submission pack:** [docs/FINAL_SUBMISSION.md](docs/FINAL_SUBMISSION.md): every form field, live call records, test status and known limits.

An inbound **English and Hindi** voice agent built on **Bolna**. It verifies a motor policy, then **registers a claim (FNOL)** or **reads a claim's status, next step and missing documents**. It **hands over to a human** for an injury, a dispute or failed identity checks.

Backend: the Mesa Sandbox API (mock data; not affiliated with or endorsed by Acko).

**Start here:** [docs/one_pager.md](docs/one_pager.md)

## Repo map
```
prompt/    system prompt + welcome message (paste into Bolna)
tools/     verify_policy / get_claim_status / file_claim JSON (+ transfer_call.md)
eval/      25-case eval set, voice test log, real API smoke-test results
docs/      one-pager, requirements, Bolna setup, business case + pilot, checklist
scripts/   validate_json.sh · build_tools.sh · api_smoke_test.sh
deck/      pitch deck source (10 slides)
```

## Run locally
```bash
cp .env.example .env              # add the class key from the case study
./scripts/validate_json.sh        # schema + template checks for the 3 tools
./scripts/build_tools.sh          # paste-ready JSON in build/ (git-ignored)
./scripts/api_smoke_test.sh       # hits the real sandbox, writes eval/api_smoke_results.md
```

## Secrets
- `.env` and `build/` are git-ignored. The tool JSON in `tools/` holds a `__MESA_CLASS_KEY__` placeholder.
- The Bolna API key is never stored here.

## Status
- API integration: verified against the live sandbox (18/18).
- Bolna agent: see `eval/test_log.md`. Only calls actually run there are reported.
