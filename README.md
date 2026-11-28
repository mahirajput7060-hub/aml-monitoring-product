# AML Transaction Monitoring Product

A product case study: how a Product Owner could cut false-positive
AML alerts without missing real suspicious activity. Includes product
documents and a SQL experiment on synthetic data.

## Result (v1)
| Rule | Alerts | False-positive % | Detection % |
|------|--------|------------------|-------------|
| Old: amount >= 2500 | 4,944 | 91.9 | 50.0 |
| New: risk score >= 50 | 1,036 | 24.1 | 98.3 |

- False positives fell from 91.9% to 24.1%.
- Detection rose from 50.0% to 98.3%.
- Alert volume fell by about 79%.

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

## Skills shown
Product discovery, PRD writing, user stories, RICE prioritisation,
roadmapping, SQL (CTEs, window functions), Python, metric design.

## Status
Product docs and experiment done. Dashboard and v2 experiment
(look-back-only window) in progress.
