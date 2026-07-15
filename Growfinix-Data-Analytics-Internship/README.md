# Growfinix Data Analytics Internship — Project Portfolio

This repository contains three data analytics projects completed during the Growfinix
internship, covering SQL, exploratory data analysis, and data cleaning across sports,
tourism, and healthcare domains.

| # | Project | Domain | Core Skill | Status |
|---|---------|--------|-------------|--------|
| 2 | Sports Analytics & Performance Metrics | IPL cricket | SQL (SQLite, CTEs, window functions) | Queries built; key insights section still has placeholder values pending real output |
| 3 | Customer Demographic & Cluster Analysis | Tourism | Python EDA (Pandas, Matplotlib) | Complete |
| 5 | Healthcare Patient Admission Trends | Hospital records | Python EDA (Pandas, Matplotlib) | Complete |

---

## Project 2 — Sports Analytics & Performance Metrics
**Folder:** `Growfinix-Sports-Analytics-SQL/`

Applies SQL to IPL match and ball-by-ball data — team win rates, top batters/bowlers, venue
scoring trends, and a KKR-specific case study — using SQLite in Google Colab.

- **Dataset:** `matches.csv` (one row per match) + `deliveries.csv` (ball-by-ball), joined on `match_id`
- **Tools:** Google Colab, pandas, SQLite, SQL (joins, CTEs, window functions)
- **Techniques:** win-rate CTEs, top-10 rankings, venue aggregation, `RANK() OVER (PARTITION BY season ...)` for per-season KKR leaders
- **Known gap:** column names vary across Kaggle dataset versions (`batsman` vs `batter`, `id` vs `match_id`) — standardized in-notebook before querying
- **Outstanding:** the Key Insights section (win %, top scorer, top wicket-taker, venue leader, KKR-specific figures) is still placeholder text pending actual query output — needs filling in from the notebook before this project is submission-ready

Full detail: [`Growfinix-Sports-Analytics-SQL/README.md`](./Growfinix-Sports-Analytics-SQL/README.md)

---

## Project 3 — Customer Demographic & Cluster Analysis
**Folder:** `Growfinix-Tourism-Demographic-Analysis/`

Analyzes tourism customer demographics and travel behavior, and profiles a pre-existing
`Cluster_Label` field in the raw data.

- **Dataset:** `tourism_consumer_behavior.csv` (2,456 rows, 10 columns, 0 nulls/duplicates)
- **Tools:** Google Colab, Python — Pandas, Matplotlib

**Headline findings:**
- Demographics are broadly even across gender (~33% each) and income skews Medium (50%)
- No single travel type dominates — Leisure, Adventure, Cultural, Religious are within a
  ~60-customer band of each other
- Spending does **not** scale with income — High-income customers are the *lowest* average
  spenders (₹2,440 vs. ₹2,576 for Medium)
- The 4 pre-existing clusters are **not meaningfully differentiated** on any measured
  dimension (age, spend, duration, review score all near-identical across clusters) —
  reported as a flat/noisy segmentation rather than forced into invented personas

Full detail: [`Growfinix-Tourism-Demographic-Analysis/README.md`](./Growfinix-Tourism-Demographic-Analysis/README.md)

---

## Project 5 — Healthcare Patient Admission Trends
**Folder:** `Growfinix-Healthcare-EDA/`

Analyzes hospital patient admissions by condition, demographics, state, time, cost, and outcome.

- **Dataset:** `Hospital_Patient_.csv` (984 rows, 15 columns, 0 nulls/duplicates)
- **Tools:** Google Colab, Python — Pandas, Matplotlib

**Headline findings:**
- 15 conditions are evenly represented (64–67 patients each); admissions are flat
  year-over-year (2022–2025) with no strong seasonal pattern
- Average length of stay: 37.7 days, longest for Cancer (42.7) and Prostate Cancer (41.6)
- **`Total_Cost` has zero variance within condition** — every patient with the same
  condition is billed an identical amount (e.g. every Cancer case costs exactly ₹25,000).
  This means it's a condition-to-price lookup, not real per-patient billing data, and the
  IQR outlier check returning zero outliers reflects that lack of variance rather than a
  genuine "no outliers" finding
- 60.1% Recovered / 39.9% Stable outcomes; 26.8% readmission rate; only 35.7% insurance-claimed

Full detail: [`Growfinix-Healthcare-EDA/README.md`](./Growfinix-Healthcare-EDA/README.md)

---

## Repository Structure
```
.
├── Growfinix-Sports-Analytics-SQL/
│   ├── Project2_Sports_Analytics_SQL.ipynb
│   ├── matches.csv
│   ├── deliveries.csv
│   ├── project2_queries.sql
│   ├── README.md
│   ├── screenshots/
│   └── Project_2_Report.docx
├── Growfinix-Tourism-Demographic-Analysis/
│   ├── Project_3_Customer_Demographic_Analysis.ipynb
│   ├── tourism_consumer_behavior.csv
│   ├── processed_tourism_data.csv
│   ├── cluster_profile_summary.csv
│   ├── README.md
│   ├── charts/
│   └── screenshots/
├── Growfinix-Healthcare-EDA/
│   ├── Project_5_Healthcare_Patient_Admission_Analysis.ipynb
│   ├── Hospital_Patient_.csv
│   ├── cleaned_hospital_data.csv
│   ├── README.md
│   ├── images/
│   └── screenshots/
└── README.md   (this file)
```

## Cross-Project Notes
A pattern worth naming across all three projects: none of the datasets required heavy
cleaning (0 nulls, 0 duplicates in every case), but each had a distinct data-integrity
issue that only surfaced by actually inspecting values rather than trusting column names
or a generic template — a mismatched cluster label, a stray whitespace variant fragmenting
a groupby, and a cost field with no real per-record variance. The recurring lesson: verify
before you clean, and verify again before you report a "finding" that might just be an
artifact of how the data was generated.
