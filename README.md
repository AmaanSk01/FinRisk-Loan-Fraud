# FinRisk — Loan Default & Fraud Risk Analytics

**Author:** Amaan Shaikh  
**Project type:** Portfolio / demo project  
**Data status:** Simulated demo data only — 8,500 simulated loans. This is not real customer, bank or employer data, and no real-world lending or fraud outcomes are claimed.

## Overview
FinRisk explores how loan-portfolio data can be analysed to understand default risk and flag patterns that may warrant fraud review. The project is designed to demonstrate an end-to-end analytics workflow using SQL and Python, from data checks and segmentation to a risk simulator for scenario exploration.

## Questions explored
- Which borrower and loan characteristics are associated with higher simulated default rates?
- How does risk vary by loan purpose, term, credit band, income band and repayment behaviour?
- Which combinations of signals could be used to prioritise cases for manual fraud review?
- How sensitive are portfolio-level risk indicators to changes in approval thresholds and interest rates?

## Tools and methods
- **SQL** — data validation, joins, aggregations, cohort and segment analysis
- **Python** — data cleaning, exploratory analysis, feature checks and visualisation
- **Risk simulator** — interactive what-if exploration of approval and pricing assumptions on the simulated portfolio
- **Filters** — segment the portfolio by borrower, loan and risk attributes to compare default and fraud-flag rates

## Approach
1. Validate the simulated loan data for missing values, duplicates and inconsistent categories.
2. Define clear default and fraud-review flags without treating simulated labels as real-world evidence.
3. Compare segments using rates and denominators, not counts alone.
4. Review risk concentrations and possible false-positive trade-offs before suggesting any threshold.
5. Use the simulator to test scenarios and document assumptions.

## Limitations
- All records are simulated for demonstration and learning.
- Findings from this demo must not be used for real credit, lending or fraud decisions.
- No employer, client or production deployment is claimed.

## Repository status
This repository currently contains the project README. Source files, queries and dashboard assets can be added as they are prepared for publication.
