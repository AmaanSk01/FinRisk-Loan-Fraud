# FinRisk — Loan Default & Fraud Risk Analytics

**Author:** Amaan Shaikh  
**Project type:** Portfolio / demo project  
**Data status:** Simulated demo data only — 8,500 simulated loans. This is not real customer, bank or employer data, and no real-world lending or fraud outcomes are claimed.

## Overview
FinRisk explores how loan-portfolio data can be analysed to understand default risk and flag patterns that may warrant fraud review, using SQL, Python, DAX and an interactive HTML dashboard with filters and a risk simulator.

## Repository structure
- `dashboard/index.html` — interactive demo dashboard with filters and risk simulator (8,500 simulated loans generated in-browser)
- `sql/loan_risk_analysis.sql` — data-quality, segmentation, risk-decile and threshold-simulator queries
- `python/loan_risk_analysis.py` — reproducible synthetic-data generation and analysis (pandas/NumPy)
- `dax/measures.dax` — Power BI measures for default rate, fraud-review flags and the approval simulator

## Questions explored
- Which borrower and loan characteristics are associated with higher simulated default rates?
- How does risk vary by loan purpose, term, credit band, income band and repayment behaviour?
- Which combinations of signals could prioritise cases for manual fraud review?
- How sensitive are risk indicators to approval thresholds?

## Limitations
- All records are simulated for demonstration and learning.
- Findings must not be used for real credit, lending or fraud decisions.
- Fraud flags mean “prioritise for review” in the simulation, not proven fraud.
- No employer, client or production deployment is claimed.
