# Bolna Agent Studio setup (exact steps)

Do these at platform.bolna.ai. Tab names may differ slightly in your Bolna version. Match by meaning.

## 0. Before you start
```bash
cd ~/Projects/acko-motor-claim-agent && ./scripts/build_tools.sh
```
This writes paste-ready tool JSON (with the class key) to `build/`. That folder is git-ignored. Paste from `build/`, never from `tools/`.

## 1. Create the agent
1. Click **New Agent** and choose **Create from scratch** (or a blank template). Name it `Acko Motor Claim Agent`.
2. **Agent / Prompt tab**
   - Welcome message: paste `prompt/welcome_message.txt`.
   - Prompt: paste all of `prompt/system_prompt.md`.

## 2. LLM tab
- Pick a model that is strong at tool calling, for example **gpt-4.1-mini** or **gpt-4o**. Mini is cheaper and faster. Move up to the larger model if it misses rules in testing.
- Temperature: **0.2** or lower. We want the rules followed, not creativity.
- Max tokens: about 200. Answers should be short.

## 3. Audio tab (this is what makes Hindi work)
- **Transcriber (STT):** a multilingual model that handles Hindi and English code-mixing, for example **Deepgram nova-3 with language `multi`**, or **Sarvam** (saarika) if it is listed. Do not lock it to `en`.
- **Voice (TTS):** a multilingual voice that speaks both English and Hindi, for example **ElevenLabs multilingual / turbo v2.5**, or a **Sarvam** voice. Test one Hindi sentence in the preview.
- Speed: slightly slow (about 0.9), so IDs are clear.

## 4. Tools tab
Do this three times, once each for `build/verify_policy.json`, `build/get_claim_status.json` and `build/file_claim.json`:
1. Click **Add tool**, then **Write manually** (custom function).
2. Paste the whole file and click **Save**.

Then add the **Transfer Call** tool:
- Number: your test mobile in +91 format.
- Description: copy it from `tools/transfer_call.md`.

Click **Save agent**.

## 5. Engine / Call tabs
- Keep interruption (barge-in) on, but make it less sensitive to short sounds. If Bolna offers "words before interrupt", set it to about 2.
- Endpointing / silence: about 500–700 ms, so callers can pause while reading a number.
- Hang up after about 15 s of silence. Maximum call length: 10 min.

## 6. Test
1. **Chat** tab: run tests 1, 2 and 4 from `eval/eval_set.md`. Open each tool call and check the parameters.
2. **Web Call** (Test call): run the rest. Check **Call History** for tool calls, the transcript and latency.
3. Write every result in `eval/test_log.md`. Only write what you actually saw.

## 7. IDs for submission
- **Agent ID:** shown in the agent URL or settings.
- **Web call link:** use the agent's share / web-call link. Open it in a private window to check it works.
- **API key:** Developers → API Keys → Create (30-day expiry). Paste it **only** into the Google Form.
