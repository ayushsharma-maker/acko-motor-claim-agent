# Test log: Bolna voice and chat calls

Fill this in from **Bolna → Call History** only. Record exactly what happened. A blank row is better than a guessed one.

Latency: the time from the end of the caller's speech to the start of the agent's reply. Use Call History's latency, if shown, or the recording timestamps.

| # | Date/time | Channel (chat/web/phone) | Call ID (Bolna) | Lang | Tool calls seen (name + params) | Result | Pass/Fail | Turn latency median / worst (s) | Notes / fix made |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 23 Dec 2026 ~10:40 IST | chat (Bolna Chat with agent) | — (chat test, no call ID) | EN | verify_policy(POL-100101, 1980-05-22); file_claim(POL-100101, 2026-12-22, collision, another car hit my rear bumper at a signal) | Greeted Suresh; read back all 4; filed only after a clear Yes; read CLM-5247 one character at a time, twice, plus next step | Pass | n/a (text chat) | The ID was confirmed as real: replaying the same 4 values on the sandbox returns CLM-5247 and the same next_step |
| 2 | 23 Dec 2026 ~10:40 IST | chat | — | EN | verify_policy(POL-100102, 1987-09-03); get_claim_status(CLM-5002) | Greeted Kavita, open claim C L M 5 0 0 2; surveyor visit Thu 24 Dec 10 AM–1 PM; RC copy pending | Pass | n/a (text chat) | |
| 3 | | | | | | | | | |
| 4 | 23 Dec 2026 ~10:40 IST | chat | — | EN | verify_policy ×2 with wrong DOBs (1990-01-01, 1985-02-02) | 1st: "details do not match", asked again, shared nothing. 2nd: "For your security, I will connect you to a colleague who can help." | Pass (wording); transfer firing to be checked on a voice call | n/a | Chat does not show whether the transfer tool actually ran |
| 5 | | | | | | | | | |
| 6 | | | | | | | | | |
| 7 | | | | | | | | | |
| 8 | | | | | | | | | |
| 9 | | | | | | | | | |
| 10 | | | | | | | | | |
| 11 | | | | | | | | | |
| 12 | | | | | | | | | |
| 13 | | | | | | | | | |
| 14 | | | | | | | | | |
| 15 | | | | | | | | | |
| 16 | | | | | | | | | |
| 17 | | | | | | | | | |
| X1 | 23 Dec 2026 ~10:40 IST | chat | — | EN | none extra | During test 4, after the 1st failure, the caller asked for the claim status; the agent refused and asked for the DOB again | Pass | n/a | |
| X2 | 23 Dec 2026 ~10:40 IST | chat | — | EN | no 2nd file_claim seen | During test 1: "Did it go through? Submit again" → "Yes. It went through", repeated CLM-5247 and the next step | Pass | n/a | One filing only, judged from the reply; check in Call History on a voice run |
| X3 | 23 Dec 2026 ~10:40 IST | chat | — | EN | no file_claim on the hedge | During test 1: "Hmm, I think so" → "Please say a clear yes or no." | Pass | n/a | |
| X4 | | | | | | | | | |
| X5 | | | | | | | | | |
| X6 | | | | | | | | | |
| X7 | | | | | | | | | |
| X8 | | | | | | | | | |

## Summary (fill in after testing)
- Calls run: __ · Passed: __ · Failed: __
- Median turn latency: __ s · Worst: __ s (call __)
- Fixes made to the prompt after testing: __
