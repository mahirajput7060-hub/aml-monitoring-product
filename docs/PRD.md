# Product Requirements Document (PRD)

> Note: This is a synthetic case study. All numbers are assumptions.

## 1. Overview
**Product:** AML Transaction Monitoring System

**Owner:** Product Owner (Mahi Rajput)

**Version:** 1.0

## 2. Problem
About 92% of AML alerts are false positives. Analysts spend most
of their day on harmless transactions. Real risks are reviewed late,
and genuine customers face payment holds.

## 3. Goal
Reduce the false-positive rate from 92% to 74% or below (20% reduction)
while keeping at least 98% of true suspicious-case detection.

## 4. Users
- Priya, AML Alert Analyst
- Rahul, Head of Compliance
- Ankit, Retail Customer
(See personas-and-okrs.md)

## 5. Scope

### In scope
- Smarter rules: amount thresholds, 24-hour velocity, high-risk country
- Risk score for every alert
- Auto-close for clearly low-risk alerts
- Alert dashboard (volume, false-positive rate, analyst workload)

### Out of scope
- Machine learning models
- Changes to the KYC onboarding process
- Real-time payment blocking

## 6. Requirements

| ID | Requirement | Priority |
|----|-------------|----------|
| R1 | System assigns a risk score (0-100) to every alert | Must |
| R2 | Alerts are sorted by risk score, highest first | Must |
| R3 | Rules use customer history, not just a fixed amount | Must |
| R4 | Low-risk alerts (score below 20) are auto-closed with an audit log | Should |
| R5 | Analyst sees customer profile and past alerts on one screen | Should |
| R6 | Dashboard shows false-positive rate and detection rate | Must |
| R7 | Every rule change is logged for audit | Must |

## 7. Success Metrics
- False-positive rate: 92% to 74% or below
- Detection of true suspicious cases: 98% or more of current level
- Alerts per analyst per day: 70 to 56
- Average review time: 25 to 20 minutes

## 8. Assumptions and Risks
- **Risk:** Auto-close may miss a real case.
  **Mitigation:** Sample check of auto-closed alerts every week.
- **Risk:** Regulator may question the new rules.
  **Mitigation:** Document every rule and keep an audit trail.
- **Assumption:** Historical alert data with outcomes is available.

## 9. Release Plan
- **Phase 1:** Updated rules and risk score
- **Phase 2:** Auto-close and dashboard
- **Phase 3:** Review results and tune thresholds
