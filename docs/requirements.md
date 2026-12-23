# Requirements, API contract and open points

Sources: the case study PDF (27 slides) and the MRS 4 exam guidelines. The separate "AI Assessment Day Brief" was not provided, so this is based on the two PDFs.

## Functional
- Inbound claim line in English and Hindi. Follow the caller when they switch.
- Verify with the policy number + DOB (`verify_policy`). Share nothing before `verified: true`.
- New claim: incident date, damage type (collision/theft/flood/fire/glass/other) and a description. Read all four back, get a clear yes, then call `file_claim`. Read the claim ID slowly.
- Status: `get_claim_status`. Check ownership. Say the status, next step and pending documents.
- Transfer: injury, dispute, 2 failed checks. Lapsed policy: don't file; offer a renewal call.

## API contract
- Base URL: `https://api-production-ace1b4c4.up.railway.app/v1`, with header `Authorization: Bearer <class key>`.
- GET sends query params; POST sends a JSON body.
- Errors come as `{error, message[, field]}`.
- Codes:
  - 401 UNAUTHORIZED
  - 404 POLICY_NOT_FOUND / CLAIM_NOT_FOUND
  - 409 POLICY_LAPSED
  - 422 BAD_REQUEST (`field` names the bad parameter)
  - 503 PACK_NOT_RELEASED
- Endpoints are as in `docs/one_pager.md`. Tool JSON is copied exactly from the case study; only the key is replaced by a placeholder.

## Contradictions and gaps found
1. The case study says to use a "submission sheet"; the exam email says to use the Google Form. **We use the form.**
2. The form has no "Eval set" field, though the guidelines list it. The eval set lives in this repo (`eval/`) and the one-pager folder.
3. The class key is embedded in the tool JSON. It's kept out of git anyway (placeholder plus a git-ignored `build/`).
4. The API does not enforce ownership: CLM-5003 is returned to anyone. The ownership check is done by the agent.
5. Filed claims are not stored, so a status lookup on a new claim returns 404. The agent says the claim was just registered instead.
6. Identical file_claim input returns the same ID, but reworded input creates a new claim. The duplicate guard is in the prompt.
7. In Bolna's POST template, quotes or line breaks in `description` could break the JSON body. The prompt keeps descriptions to plain text.
8. Test 16 needs a "test copy" with a wrong key. Run it on a duplicate agent, so the graded agent is never broken.

## Acceptance criteria
All 25 cases in `eval/eval_set.md` pass on Bolna, with 0 critical failures. A grader can open the web-call link in a private window.
