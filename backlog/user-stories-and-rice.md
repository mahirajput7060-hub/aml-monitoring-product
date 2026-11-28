## User Stories


**US1 (R1): Risk score**

As an analyst, I want every alert to have a risk score (0-100) so I know how serious it is.
- AC1: Given a new alert is created, When it appears in the queue, Then it shows a risk score from 0 to 100.
- AC2: Given a customer's history or rule hits change, When the alert is re-evaluated, Then the risk score is updated.

**US2 (R2): Sort by risk**

As an analyst, I want alerts sorted by risk score, highest first, so I review the riskiest cases first.
- AC1: Given the alert queue has alerts with different scores, When I open the queue, Then alerts are sorted by score, highest first.
- AC2: Given two alerts have the same score, When the queue loads, Then the older alert appears first.

**US3 (R3): History-based rules**

As a compliance head, I want rules to use each customer's past behaviour so normal activity doesn't raise alerts.
- AC1: Given a payment is within the customer's usual range, When the rules run, Then no alert is created.
- AC2: Given a payment is far above the customer's average, When the rules run, Then an alert is created.

**US4: 24-hour velocity rule**

As a compliance head, I want an alert when a customer makes many payments in 24 hours so fast structuring is caught.
- AC1: Given a customer's payments in 24 hours cross the set count or total limit, When the next payment is processed, Then an alert is created.
- AC2: Given I am a compliance admin, When I change the limit, Then the new limit applies to future payments.

**US5: High-risk country rule**

As a compliance head, I want extra scoring for payments to high-risk countries so risky corridors get attention.
- AC1: Given a payment goes to a country on the high-risk list, When the score is calculated, Then extra points are added.
- AC2: Given I update the country list, When the next payment is scored, Then the updated list is used without a code change.

**US6 (R4): Auto-close low risk**

As an analyst, I want alerts with a score below 20 auto-closed so I don't waste time on harmless ones.
- AC1: Given an alert has a score below 20, When it is created, Then it is closed with the reason "auto-closed low risk".
- AC2: Given an alert is auto-closed, When the closure happens, Then an audit log entry is saved.

**US7 (R5): One-screen customer view**

As an analyst, I want the customer profile and past alerts on one screen so I don't switch between systems.
- AC1: Given I open an alert, When the page loads, Then I see the customer profile and the last 5 alerts with their outcomes.
- AC2: Given I open an alert, When the page loads, Then it finishes loading in under 3 seconds.

**US8 (R6): Dashboard**

As a compliance head, I want a dashboard with false-positive rate and detection rate so I can show control quality.
- AC1: Given I open the dashboard, When it loads, Then I see false-positive rate, detection rate and alert volume by rule.
- AC2: Given a new day starts, When the daily refresh runs, Then the dashboard shows the latest data.

**US9 (R7): Rule change audit**

As a compliance head, I want every rule change logged so I can answer audit questions.
- AC1: Given a rule is changed, When the change is saved, Then the log records who, when, old value and new value.
- AC2: Given a log entry exists, When anyone tries to edit it, Then the system blocks the edit.

**US10: Weekly sample check**

As a compliance head, I want a weekly sample of auto-closed alerts reviewed so missed cases are caught early.
- AC1: Given alerts were auto-closed this week, When the weekly job runs, Then 5% of them are picked at random for review.
- AC2: Given a reviewer checks a sampled alert, When they submit the review, Then the result is recorded.

  ## RICE Scoring

RICE = (Reach x Impact x Confidence) / Effort

- Reach: 1-10 (share of users or alerts affected)
- Impact: 0.5 low, 1 medium, 2 high, 3 massive
- Confidence: how sure we are about the estimates
- Effort: person-weeks

| Story | Reach | Impact | Confidence | Effort | RICE | Rank |
|-------|-------|--------|-----------|--------|------|------|
| US2 Sort by risk | 10 | 2 | 100% | 1 | 20.0 | 1 |
| US4 24h velocity rule | 8 | 2 | 80% | 2 | 6.4 | 2 |
| US10 Weekly sample check | 4 | 2 | 80% | 1 | 6.4 | 2 |
| US1 Risk score | 10 | 3 | 80% | 4 | 6.0 | 4 |
| US7 One-screen view | 10 | 2 | 80% | 3 | 5.3 | 5 |
| US5 High-risk country rule | 6 | 1 | 80% | 1 | 4.8 | 6 |
| US3 History-based rules | 9 | 3 | 80% | 5 | 4.3 | 7 |
| US9 Rule change audit | 4 | 2 | 100% | 2 | 4.0 | 8 |
| US6 Auto-close low risk | 8 | 3 | 50% | 4 | 3.0 | 9 |
| US8 Dashboard | 5 | 2 | 80% | 3 | 2.7 | 10 |

## Note

US2 ranks first because it is cheap and helps every analyst, but it depends on US1 (the risk score), so US1 is built first. US6 ranks low because confidence is only 50%: auto-close carries the most risk.
