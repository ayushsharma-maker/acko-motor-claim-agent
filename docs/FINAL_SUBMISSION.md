# Final submission checklist: Acko Motor Claim Voice Agent

Ayush Sharma · Section B · MRS #4 · 23 Dec 2026. Every value below was checked; ⚠️ means **you** must do it.

## Form fields (copy-paste)

| Form field | Value |
|---|---|
| Name | Ayush Sharma |
| Use Case | Acko: Motor claim (inbound new claim (FNOL) + claim status voice agent, English/Hindi) |
| Bolna Agent ID | `57c976a2-cb4d-43dd-90cb-0255f18e28df` |
| Bolna API Key | ⚠️ YOU: platform.bolna.ai → sidebar **Developers** (bottom) → **API Keys** → **Create**. Copy it and paste it **only into the form**. Never into chat, GitHub, the deck or screenshots. |
| Call Link | ⚠️ YOU: no public web-call link was found in the Bolna dashboard. *Agent Studio → ⋮ → Share* gives `https://bolna.ai/a/57c976a2-cb4d-43dd-90cb-0255f18e28df`, but that is an **"Import your agent"** page that asks for sign-in, not a call page. If the form needs a link, use it and note "Bolna agent share link (import); test via Web Call in the Bolna dashboard". |
| Pitch Deck | https://claude.ai/artifact/CYhZN8X5SBLxEWifzdgXiS ⚠️ YOU: it is **private** now. Open it → **Share** → anyone with the link can view → test it in a private window. |
| One Pager | https://github.com/ayushsharma-maker/acko-motor-claim-agent/blob/main/docs/one_pager.md |
| GitHub | https://github.com/ayushsharma-maker/acko-motor-claim-agent |
| Eval set | https://github.com/ayushsharma-maker/acko-motor-claim-agent/blob/main/eval/eval_set.md |
| Test log | https://github.com/ayushsharma-maker/acko-motor-claim-agent/blob/main/eval/test_log.md |
| Claude History | ⚠️ YOU: this conversation → **Share** → copy the link. |

## Live call records (Bolna → Call History → Acko Motor Claim Agent)
Recordings and transcripts open from each row (*Recordings, transcripts, etc.*). They need a Bolna login: the recording URL https://api.bolna.ai/recordings/call/<execution-id> returns 401 without one. For a public demo, download it (Debugging page → *Download recording*) and upload it to Drive with "Anyone with the link".

| Time (23 Dec) | Execution ID | Length | What happened | Verdict |
|---|---|---|---|---|
| 12:02 | b58752d0-00b5-4dd4-b57f-9efdab3e435b | 2m 1s | POL-100102 with a wrong DOB (3 Feb 1998) twice → verify_policy 200, verified false ×2 → "For your security…" → transfer called, returned **400** | Security rule ✅ · transfer ❌ |
| 12:21 | 434b0b01-fe09-43a8-af1c-2d864eabdb32 | 3m 9s | Suresh verified (Hindi/English); new claim; read back all 4 details; "yes" → file_claim **200** → C L M 5 2 6 2 read twice | ✅ |
| 12:32 | 921e7426-ebbc-4017-bcab-9e04265bd6ea | 3m 1s | Suresh verified → status of CLM-5262 → get_claim_status **404** (the sandbox does not store new claims) → agent read it back, invented nothing | ✅ agent · sandbox limit |
| 12:39 | f8c5d0a1-1904-445b-85ad-400d3e724c1d | 15s | Agent hung up with "Transcription error": Bolna Syl speech-recognition connection error | ❌ → STT switched to Deepgram |
| 12:39 | 8d13c502-dac1-4711-979a-a1823d1d24d0 | 15s | Same Syl error | ❌ (same cause) |
| 13:03 | 8d3ec78f-47ca-4de0-a8c2-11808018f046 | 1m 23s | **After all fixes.** Kavita: "p o l one zero zero one zero two", "third september nineteen eighty seven" → verify_policy **200** → "Thank you, Kavita… one open claim, C L M 5 0 0 2" → get_claim_status **200** → surveyor visit Thu 24 Dec 10 AM–1 PM, RC copy pending → polite close | ✅ **Pass (test 2)** |
| 12:46 | 5dcec9f2-ca2b-4aa0-bf02-fdc61a3a44a4 | 2m 11s | On Deepgram. Caller said 7 digits → verify_policy(POL-1001002) → **422**; the agent kept asking without a read-back | ❌ → prompt fix + endpointing 1000 ms (fix chat-tested, not voice re-tested) |

## Five live test scenarios: status

| # | Scenario | Result |
|---|---|---|
| 1 | Claim status (Kavita, CLM-5002) | ✅ **Passed** live (13:03, after the Deepgram + prompt fixes) |
| 2 | New claim with read-back and clear yes (Suresh) | ✅ **Passed** live (12:21) |
| 3 | Two failed identity checks → transfer | ✅ Security rule passed live (12:02) · ❌ the transfer itself returned 400 on a web call |
| 4 | Status of a claim filed in an earlier call | ⚠️ 404 as expected: sandbox limitation. The agent behaved correctly (12:32). |
| 5 | Injury → 112 + transfer | ⏳ **Untested by voice**. Passes in chat. |

Chat (Bolna "Chat with agent"): 23 of 25 eval cases run, all pass; X8 (Hindi) failed first and passed after a prompt fix. Not run: 16 (wrong-key test copy) and 17 (turn latency).

## Known limitations and unresolved issues
1. **The sandbox does not store filed claims.** POST returns a real ID (e.g. CLM-5262), but GET on it returns 404. A status check after filing only works in the same call.
2. **Transfer is unproven.** The web call's transfer to +91 phone returned 400. Not tested on a phone call.
3. **Speech recognition:** Bolna Syl failed at 12:39; Deepgram nova-3 is now live and tested once (12:46). Spelled-out IDs got split up; endpointing was raised from 200 to 1000 ms (replies ~0.8 s slower). Deepgram plus 1000 ms endpointing worked on the 13:03 call.
4. **Turn latency was not measured.** The API alone has a median of 0.22 s; one live tool call took 0.21 s.
5. **Test 16 (wrong API key) was not run.** It needs a duplicated test agent.
6. The agent is set to Hindi as the default language; the prompt starts in English and follows the caller.
