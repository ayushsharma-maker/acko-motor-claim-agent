# Transfer Call (Bolna built-in tool)

Not a custom JSON: add it in Agent Studio → Tools → **Transfer Call**.

| Field | Value |
|---|---|
| Name | `transfer_call_human` (or Bolna's default name) |
| Phone number | Human claims desk. For the exam: the number set in Bolna (kept out of this repo). |
| When to use (description) | Transfer immediately when: the caller or anyone in the vehicle is injured or hurt; the caller disputes a decision, complains about a rejected or unfair claim, or is angry and asks for a person; identity check failed twice (verified false twice, or policy not found twice); a tool fails (401/5xx/timeout) and the caller accepts a human; the caller asks for a human. |
| Pre-transfer line (EN) | "I am connecting you to a colleague now. Please stay on the line." |
| Pre-transfer line (HI) | "Main aapko abhi ek colleague se jod rahi hoon. Kripya line par bane rahiye." |

Web calls cannot always be bridged to a phone number; on a web call, confirm the transfer
tool fires in **Call History** (that is what the grader reads).
