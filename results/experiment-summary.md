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

| Rule | Alerts | False alerts | False-positive % | Detection % |
|------|--------|--------------|------------------|-------------|
| Old: amount >= 2500 | 4,944 | 4,544 | 91.9 | 50.0 |
| New: risk score >= 50 | 1,036 | 250 | 24.1 | 98.3 |

## Against the OKRs
- KR1: False-positive rate 92% to 74% or below. **Met (24.1%).**
- KR2: Detection at 98% or more. **Met (98.3%).**

## What I learned
- A fixed amount threshold misses structuring (many small payments)
  and floods analysts with harmless large payments.
- Combining amount, country and velocity in one score cut alert
  volume by about 79%.

## Limitations
- The data was generated with known suspicious patterns, and the rules
  were designed for those patterns, so results are optimistic.
- The 24-hour velocity window looks 24 hours before and after each
  payment. A real-time system could only look back, which would
  lower detection of structuring.
- Real data is messier. Thresholds would need tuning on real history.

## Next steps
- Re-run with a look-back-only window.
- Tune thresholds and test on a separate dataset.
