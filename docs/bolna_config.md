# Live Bolna configuration (as set and checked after a page reload, 23 Dec 2026)

| Area | Setting |
|---|---|
| Agent | Acko Motor Claim Agent · ID `57c976a2-cb4d-43dd-90cb-0255f18e28df` · Voice engine: Cascaded |
| Welcome message | `prompt/welcome_message.txt` (exact) |
| Prompt (Canvas) | `prompt/system_prompt.md`. Bolna template sections removed; checked by SHA-256 as identical after a reload (10,328 characters, 10 sections, version after the 23 Dec live-call fixes (6-digit policy check + 422 read-back)) |
| LLM | openai **gpt-5.4-mini** (Standard), 400 output tokens, verbosity Low, reasoning effort Low. Not gpt-4.1-mini: Bolna marks it "to be deprecated". Fallback if latency is high: gpt-4o-mini. |
| Voice (TTS) | ElevenLabs · Eleven Turbo v2.5 (multilingual) · voice "Tripti - Calm and Clear" |
| Transcription (STT) | **deepgram nova-3** (changed 23 Dec ~12:45). Was Bolna **Syl**: both 12:39 web calls (f8c5d0a1…, 8d13c502…) were hung up by the agent with "Transcription error"; the execution log showed "Speech recognition service (bolna) connection error" from syl at 0.07 s. Earlier Syl calls (12:21, 12:32) worked. |
| Language | Hindi (Default) in Bolna. The prompt starts in English and follows the caller. To be confirmed on the first test call. |
| Tools | verify_policy, get_claim_status, file_claim: SHA-256 checked as identical to `tools/*.json` (key filled in from `.env`) |
| Transfer Call | Phone destination: tester's mobile (kept out of this public repo). Description: transfer at once for injury, dispute, 2 failed checks, a request for a human, or a tool failure the caller accepts. Pre-tool message: "I am connecting you to a colleague now. Please stay on the line." |
| Cost | $0.06/min (Standard rate, India routing) |
| Engine | Endpointing raised from 200 ms to **1000 ms** (23 Dec ~13:00). The 12:46 Deepgram call split a spelled-out policy number into fragments ("p o", "l", "one zero"), several marked "Not sent to agent". Trade-off: about 0.8 s slower replies. Other Engine values unchanged: linear delay 300 ms, interruption after 2 words, user-online message after 10 s, hang up after 15 s of silence, total call timeout 300 s. |
