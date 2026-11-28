# Roadmap (Now / Next / Later)

> Note: Synthetic case study. Order is based on RICE scores and dependencies.

## Now: build first (Weeks 1-4)
Goal: smarter rules and a risk score.

| Item | Story | Why now |
|------|-------|---------|
| Risk score (0-100) | US1 | Everything else depends on it |
| Sort alerts by risk | US2 | Highest RICE score (20.0), cheap to build |
| 24-hour velocity rule | US4 | High impact, moderate effort |
| High-risk country rule | US5 | Quick win, 1 week of effort |

**Outcome:** analysts see the riskiest alerts first.

## Next: build after Now is stable (Weeks 5-8)
Goal: better accuracy and visibility.

| Item | Story | Why next |
|------|-------|----------|
| History-based rules | US3 | Biggest false-positive reducer, but 5 weeks of effort |
| One-screen customer view | US7 | Faster reviews |
| Rule change audit log | US9 | Needed before regulators review the new rules |
| Dashboard | US8 | Proves the false-positive reduction |

**Outcome:** false positives fall and leadership can see it.

## Later: build once we have evidence (Weeks 9+)
Goal: automation with safeguards.

| Item | Story | Why later |
|------|-------|-----------|
| Auto-close low-risk alerts | US6 | Highest risk, only 50% confidence |
| Weekly sample check | US10 | Ships together with auto-close as its safety net |
| Threshold tuning | n/a | Needs real results from Now and Next |

**Outcome:** analysts spend time only on real risk.

## Not planned (out of scope)
- Machine learning models
- KYC onboarding changes
- Real-time payment blocking

## How this roadmap changes
- If the dashboard shows false positives are not falling, we revisit the rules before building anything in Later.
- If compliance asks for auditability earlier, US9 moves to Now.
