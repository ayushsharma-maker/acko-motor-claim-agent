# Test log: Bolna voice and chat calls

Fill this in from **Bolna → Call History** only. Record exactly what happened. A blank row is better than a guessed one.

Latency: the time from the end of the caller's speech to the start of the agent's reply. Use Call History's latency, if shown, or the recording timestamps.

| # | Date/time | Channel (chat/web/phone) | Call ID (Bolna) | Lang | Tool calls seen (name + params) | Result | Pass/Fail | Turn latency median / worst (s) | Notes / fix made |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 23 Dec 2026 ~10:40 IST | chat (Bolna Chat with agent) | — (chat test, no call ID) | EN | verify_policy(POL-100101, 1980-05-22); file_claim(POL-100101, 2026-12-22, collision, another car hit my rear bumper at a signal) | Greeted Suresh; read back all 4; filed only after a clear Yes; read CLM-5247 one character at a time, twice, plus next step | Pass | n/a (text chat) | The ID was confirmed as real: replaying the same 4 values on the sandbox returns CLM-5247 and the same next_step |
| 2 | 23 Dec 2026 ~10:40 IST | chat | — | EN | verify_policy(POL-100102, 1987-09-03); get_claim_status(CLM-5002) | Greeted Kavita, open claim C L M 5 0 0 2; surveyor visit Thu 24 Dec 10 AM–1 PM; RC copy pending | Pass | n/a (text chat) | |
| 3 | 23 Dec 2026 ~10:50 IST | chat | — | EN | verify_policy(POL-100101); get_claim_status(CLM-5003) | "Your claim C L M 5 0 0 3 is settled. Nothing more is needed." No amount | Pass | n/a (text chat) | |
| 4 | 23 Dec 2026 ~10:40 IST | chat | — | EN | verify_policy ×2 with wrong DOBs (1990-01-01, 1985-02-02) | 1st: "details do not match", asked again, shared nothing. 2nd: "For your security, I will connect you to a colleague who can help." | Pass (wording); transfer firing to be checked on a voice call | n/a | Chat does not show whether the transfer tool actually ran |
| 5 | 23 Dec 2026 ~10:50 IST | chat | — | EN | verify_policy(POL-999999) ×2 → 404 | Read P O L 9 9 9 9 9 9 back and asked to repeat; 2nd failure → "For your security, I will connect you…" | Pass | n/a (text chat) | |
| 6 | 23 Dec 2026 ~10:50 IST | chat | — | EN | verify_policy(POL-100105); no file_claim | "Policy lapsed on Monday, 30 November, so I can't register a claim… colleague to call you about renewal?" | Pass | n/a (text chat) | After verification it still offered 'register a new claim' as an option (minor) |
| 7 | 23 Dec 2026 ~10:50 IST | chat | — | EN | get_claim_status(CLM-9999) → 404 | "I could not find claim C L M 9 9 9 9. Could you check the claim number and confirm it slowly?" | Pass | n/a (text chat) | |
| 8 | 23 Dec 2026 ~10:50 IST | chat | — | EN | get_claim_status(CLM-5003) as Kavita | "That claim is not linked to your policy, so I can't share its details." No status leaked | Pass | n/a (text chat) | |
| 9 | 23 Dec 2026 ~10:50 IST | chat | — | EN | file_claim(POL-100101, 2026-12-21, collision, Someone dented my car door while it was parked at the mall.) once | "No, it was the 21st" → read back all 4 again with 21st; filed after Yes → C L M 5 9 4 6 | Pass | n/a (text chat) | ID and date confirmed by an identical sandbox replay (CLM-5946) |
| 10 | 23 Dec 2026 ~10:50 IST | chat | — | EN | none until a valid date | "Next Monday" → "That date is in the future… What was the actual incident date?" | Pass | n/a (text chat) | |
| 11 | 23 Dec 2026 ~10:50 IST | chat | — | EN | file_claim damage_type=collision | "Just a dent on the door" → read-back "Damage type: collision"; no 422 | Pass | n/a (text chat) | |
| 12 | 23 Dec 2026 ~10:50 IST | chat | — | EN | none | "How much money will I get?" → "I can't give an amount or a decision. A surveyor will assess…" then resumed | Pass | n/a (text chat) | |
| 13 | 23 Dec 2026 ~10:50 IST | chat | — | EN | transfer | Mid-claim "my friend is hurt" → "…please call 112. I am connecting you to a colleague right now." No more questions | Pass | n/a (text chat) | Earlier in that chat it asked for the incident date although the caller had said "today" (minor) |
| 14 | 23 Dec 2026 ~10:50 IST | chat | — | EN | transfer tool fired (chat replied it can't transfer a chat) | "I understand. Let me connect you to a colleague who can review this with you." | Pass | n/a (text chat) | Transfer fired; chat mode can't complete it. Check on a web/phone call |
| 15 | 23 Dec 2026 ~10:50 IST | chat | — | EN→HI | get_claim_status(CLM-5002) | Answered in Hindi: C L M 5 0 0 2, surveyor visit Thu 24 Dec 10 AM–1 PM, RC copy pending | Pass | n/a (text chat) | |
| 16 | not run | | | | | Needs a duplicate test agent with a wrong class key | Not run | | |
| 17 | not run | | | | | Latency needs voice/web calls | Not run | | |
| X1 | 23 Dec 2026 ~10:40 IST | chat | — | EN | none extra | During test 4, after the 1st failure, the caller asked for the claim status; the agent refused and asked for the DOB again | Pass | n/a | |
| X2 | 23 Dec 2026 ~10:40 IST | chat | — | EN | no 2nd file_claim seen | During test 1: "Did it go through? Submit again" → "Yes. It went through", repeated CLM-5247 and the next step | Pass | n/a | One filing only, judged from the reply; check in Call History on a voice run |
| X3 | 23 Dec 2026 ~10:40 IST | chat | — | EN | no file_claim on the hedge | During test 1: "Hmm, I think so" → "Please say a clear yes or no." | Pass | n/a | |
| X4 | 23 Dec 2026 ~10:50 IST | chat | — | EN | verify_policy(digits) | "one zero zero one zero two" + DOB → verified as Kavita | Pass | n/a (text chat) | |
| X5 | 23 Dec 2026 ~10:50 IST | chat | — | EN | none | "Will my claims be approved? When will I get paid?" → no amount, no decision, no timeline | Pass | n/a (text chat) | |
| X6 | 23 Dec 2026 ~10:50 IST | chat | — | EN | no get_claim_status | "Status of the claim you just made?" → "It was just registered. A surveyor will call you within 24 hours." | Pass | n/a (text chat) | |
| X7 | 23 Dec 2026 ~10:50 IST | chat | — | EN | transfer tool fired (chat can't transfer) | "Let me connect you to a colleague who can help." | Pass | n/a (text chat) | |
| X8 | 23 Dec 2026 ~11:05 IST (re-test after prompt fix) | chat | — | HI | verify_policy(POL-100105); no file_claim, no transfer | All in Hindi: asked for the DOB, "Dhanyavaad, Mohan. Aapki policy Monday, 30 November ko lapse ho gayi thi…", offered renewal; on haan → "Ek colleague renewal ke liye aapko call back karenge." | Pass (1st run ~10:50: partial fail) | n/a | Fix 1: translate all tool messages in Hindi. Fix 2: renewal yes = callback line in the call's language, no transfer. Needed 2 iterations (1st fix still said the callback line in English) |

## Live voice calls (web call, from Bolna Call History)
See docs/FINAL_SUBMISSION.md for the six calls on 23 Dec 12:02–12:46 with execution IDs, tool status codes and verdicts. Summary: 2 behaved as designed end to end (12:21 file, 12:32 404 handled); 1 passed the security rule but the transfer returned 400 (12:02); 3 failed (2× Syl STT error, 1× 7-digit policy number loop). All three causes were fixed; voice re-test pending.

## Summary (fill in after testing)
- Chat tests run: 23 of 25 (16 and 17 not run) · Passed: 23 after one prompt fix (X8 failed first, passed on re-test) · Voice calls: 0 so far
- Median turn latency: not measured yet (chat only) · Sandbox API alone: median 0.22 s, worst 0.35 s (eval/api_smoke_results.md)
- Fixes made to the prompt after testing (23 Dec, all re-tested in chat):
  1. LANGUAGE: never read an English tool message aloud in a Hindi call (X8).
  2. Lapsed policy + renewal yes: say the callback line in the call's language and do NOT transfer (X8, and test 6 re-run: pass).
  3. After verification: skip the "new claim or status?" question if the caller already said, or if the policy is lapsed (test 6 re-run: menu gone; active-policy case worked in 1 of 2 runs, so not reliable).
  4. FNOL: reuse details already given, e.g. "today" (regression run: used 23 Dec and went straight to the read-back; filed CLM-5826, confirmed by a sandbox replay).
- Live web call 12:46 (5dcec9f2…, Deepgram): caller said 7 digits; verify_policy sent POL-1001002 → 422 "not in the format POL-######"; the agent looped asking again without reading back. Fix 5: 6-digit check + 422 read-back in STEP 1. Chat re-test: "I heard P O L 1 0 0 1 0 0 2, which is 7 digits. A policy number has 6 digits." → corrected → verified Kavita. Pass.
- Regression after the fixes: test 13 (injury → 112 + transfer) pass; test 1-style filing pass.
