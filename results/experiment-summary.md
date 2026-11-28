# Experiment Summary: Old Rule vs New Rule

> Synthetic data (50,400 transactions, 800 truly suspicious).
> This is a controlled simulation. The numbers show the method,
> not real-world performance.

## Setup
- **Old rule:** alert on any payment of 2,500 or more.
- **New rule:** risk score with points for large amounts, high-risk
  countries and 24-hour payment velocity. Alert at 50 points or more.
- Both rules are measured against the `is_suspicious` ground truth.

## Results

| Version | Window | Velocity trigger | Alerts | False-positive % | Detection % |
|---------|--------|------------------|--------|------------------|-------------|
| Old rule | n/a | amount >= 2500 | 4,944 | 91.9 | 50.0 |
| v1 | 24h before and after | 5 payments / 5,000 | 1,036 | 24.1 | 98.3 |
| v2 | 24h look-back only | 5 payments / 5,000 | 828 | 23.8 | 78.9 |
| v3 | 24h look-back only | 3 payments / 3,000 | 1,622 | 56.1 | 89.0 |
| v4 (chosen) | 24h look-back only | 4 payments / 4,000 | 933 | 28.0 | 84.0 |

v1 is optimistic because it uses future payments, which a live
system cannot see. v2 to v4 are realistic.

## Chosen version: v4
v4 balances detection against analyst workload. It cuts false
positives from 91.9% to 28.0% and raises detection from 50% to 84%.

## Against the OKRs
- KR1: False-positive rate at 74% or below. **Met (28.0%).**
- KR2: Detection at 98% or more. **Not met (84.0%).** A velocity rule
  cannot catch the first payments of a burst, so its ceiling is about
  90% on this data. Reaching 98% would need another signal.

## Trade-off
Lowering the threshold raises detection but floods analysts with
false alerts (v3). A real PO would let compliance choose the balance,
because a missed case is a regulatory risk and a false alert is a time cost.

## What I learned
- A fixed amount threshold misses structuring (many small payments)
  and floods analysts with harmless large payments.
- Combining amount, country and velocity in one score cut alert volume by about 81% and false positives from 91.9% to 28.0%.
- Lowering the velocity threshold raised detection but flooded analysts with false alerts, so tuning is a trade-off, not a free gain.

## Limitations
- The data was generated with known suspicious patterns, so results are optimistic.
- Real data is messier. Thresholds would need tuning on real history.
- Thresholds were tuned on the same data they are measured on, so a separate test set is needed.

## Next steps
- Add a multi-day customer activity rule to catch the first payments of a burst.
- Test the chosen thresholds on a separate dataset.
