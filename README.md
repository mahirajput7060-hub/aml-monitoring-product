# AML Transaction Monitoring Product

A product case study: how a Product Owner could cut false-positive
AML alerts without missing real suspicious activity. Includes product
documents and a SQL experiment on synthetic data.

## Result
| Rule | Alerts | False-positive % | Detection % |
|------|--------|------------------|-------------|
| Old: amount >= 2500 | 4,944 | 91.9 | 50.0 |
| New (v4, look-back only) | 933 | 28.0 | 84.0 |
| dashboard | [Power BI file](aml_dashboard.pbix) and screenshot (Dashboard.png) |


- False positives fell from 91.9% to 28.0%.
- Detection rose from 50.0% to 84.0%.
- Alert volume fell by about 81%.
- Five rule versions tested; full trade-off in the experiment summary.
- ![Dashboard](Dashboard.png)

> Synthetic data and a controlled simulation. The numbers show the
> method, not real-world performance. See limitations in the summary.

## Problem
Over 90% of AML alerts are false positives. Analysts waste hours on
harmless transactions, and real risks get delayed.

## Goal
Cut false positives by 20% while keeping detection of truly
suspicious cases.

## What is in this repo
| Folder | Contents |
|--------|----------|
| docs | [Personas and OKRs](docs/personas-and-okrs.md), [PRD](docs/PRD.md), [Roadmap](docs/roadmap.md) |
| backlog | [User stories and RICE](backlog/user-stories-and-rice.md) |
| data | Synthetic data generator (Python) |
| sql | Rule logic (CTEs and window functions) |
| results | [Experiment summary](results/experiment-summary.md) |

## How to run
1. Run `data/generate_transactions.py` to create `transactions.csv`.
2. Load the CSV into a table named `txn` (for example `con.register('txn', df)` in DuckDB), then run the query in `sql/rules.sql`.
3. Load the results into Power BI to build the dashboard.

## Skills shown
Product discovery, PRD writing, user stories, RICE prioritisation,
roadmapping, SQL (CTEs, window functions), Python, metric design.

## Status
Product docs, experiment and dashboard complete.
