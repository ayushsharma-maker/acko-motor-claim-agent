# Cost, latency and the 4-week pilot

All figures are marked **sourced** or **estimate**. Replace the estimates with Acko data in week 1 of the pilot.

## Inputs
| Input | Value | Basis |
|---|---|---|
| Acko customers | 8 crore+ (company-wide) | Sourced: acko.com claim-process page, Dec 2025 |
| Motor share of the business | >98% of product mix | Sourced: Acko GI CEO, Business Today, 28 May 2025 |
| Claim-line calls a month | 10,000 | Estimate, for sizing |
| Human handle time | 6 min | Estimate |
| Human loaded cost | ₹20/min | Estimate, below vendor benchmarks of ₹25–30/min (caller.digital, edesy.in blogs, 2026) |
| Agent call length | 4 min | Estimate; to be measured in Bolna |
| Bolna platform | ₹5.52/min (standard models) | Sourced: bolna.ai/pricing |
| Telephony | about ₹1/min (range ₹0.70–1.20) | Sourced: Indian cloud-telephony price lists (itforsme.in) |
| Transfer rate | 25% | Estimate; the pilot measures it |
| One-time setup | ₹10 lakh | Estimate (integration, QA, prompt tuning) |

## Per call
| | Human | Voice agent |
|---|---|---|
| Direct cost | 6 × ₹20 = ₹120 | 4 × ₹6.5 = ₹26 |
| Transfers | n/a | 25% × ₹120 = ₹30 |
| **Blended** | **₹120** | **₹56** |

- **Saving:** ₹64 per call × 10,000 calls = **₹6.4 lakh/month**.
- **Payback:** ₹10 lakh ÷ ₹6.4 lakh ≈ **1.6 months** (estimate).
- **Sensitivity:** the saving falls to zero only at a transfer rate of about 78% ((120−26)/120).

## Latency
| Part | Measured | Source |
|---|---|---|
| Claim API | median 0.22 s, worst 0.35 s (18 calls) | `eval/api_smoke_results.md` |
| End-to-end turn (STT + LLM + TTS + tool) | [fill from Bolna call history] | `eval/test_log.md` |

Mitigation for a slow tool: each tool has a `pre_call_message` that plays while it runs. The prompt tells the agent to wait without repeating the question.

## Four-week pilot
| Week | Scope | Exit check |
|---|---|---|
| 1 | Staff run the 25-case eval on staging | Every case passes; 0 critical failures |
| 2 | 10% of after-hours claim calls | No critical failures; transfer rate tracked |
| 3 | 25% of calls; a claims lead reviews 50 calls a week | Containment trend |
| 4 | 50% of status and new-claim calls | Go / no-go |

**The metric:** the share of calls resolved with no human (containment).

**Go if all of these hold:**
- containment ≥ 60%
- 0 filings without a clear yes, and 0 data shown to the wrong caller (hard stop)
- CSAT within 0.2 of human calls
- median turn latency < 1.5 s

**Ask:** approval for the pilot, a staging API key, and 2 hours a day of a claims lead's time.
