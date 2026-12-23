# Live Bolna configuration (as set and checked after a page reload, 23 Dec 2026)

| Area | Setting |
|---|---|
| Agent | Acko Motor Claim Agent · ID `57c976a2-cb4d-43dd-90cb-0255f18e28df` · Voice engine: Cascaded |
| Welcome message | `prompt/welcome_message.txt` (exact) |
| Prompt (Canvas) | `prompt/system_prompt.md`. Bolna template sections removed; checked by SHA-256 as identical after a reload (9,845 characters, 10 sections, version after the 23 Dec test fixes) |
| LLM | openai **gpt-5.4-mini** (Standard), 400 output tokens, verbosity Low, reasoning effort Low. Not gpt-4.1-mini: Bolna marks it "to be deprecated". Fallback if latency is high: gpt-4o-mini. |
| Voice (TTS) | ElevenLabs · Eleven Turbo v2.5 (multilingual) · voice "Tripti - Calm and Clear" |
| Transcription (STT) | Bolna **Syl** (Hinglish ASR). VAD 0.5, end-of-turn silence 500 ms. Keywords/Context are disabled by Bolna for Syl. |
| Language | Hindi (Default) in Bolna. The prompt starts in English and follows the caller. To be confirmed on the first test call. |
| Tools | verify_policy, get_claim_status, file_claim: SHA-256 checked as identical to `tools/*.json` (key filled in from `.env`) |
| Transfer Call | Phone destination: tester's mobile (kept out of this public repo). Description: transfer at once for injury, dispute, 2 failed checks, a request for a human, or a tool failure the caller accepts. Pre-tool message: "I am connecting you to a colleague now. Please stay on the line." |
| Cost | $0.06/min (Standard rate, India routing) |
