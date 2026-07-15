# Growfinix Internship — Project 2: Sports Analytics & Performance Metrics

## 1. Project Overview
This project applies SQL to IPL (Indian Premier League) match and ball-by-ball data to analyze team performance, batting and bowling metrics, venue-based scoring patterns, and a focused case study of Kolkata Knight Riders (KKR). All queries were run in Google Colab using SQLite as the in-memory database engine.

## 2. Objective
To extract actionable insights from historical IPL data — team win rates, top performers, venue trends, and season-by-season KKR performance — using SQL techniques including joins, CTEs, aggregation, and window functions.

## 3. Dataset
- Source: Kaggle IPL dataset
- `matches.csv` — one row per match (teams, venue, toss, winner, season)
- `deliveries.csv` — ball-by-ball data (batter, bowler, runs, dismissals, per delivery)
- Join key: `match_id`

> ⚠️ Column names vary slightly across different versions of this Kaggle dataset (e.g. `batsman` vs `batter`, `id` vs `match_id`). This project standardizes column names in the notebook (Steps 6–7) before running SQL.

## 4. Tools Used
- Google Colab
- Python (pandas)
- SQLite (`sqlite3`, in-memory database)
- SQL (joins, CTEs, window functions, aggregation)
- GitHub

## 5. Project Workflow
1. Upload `matches.csv` and `deliveries.csv` to Colab
2. Load into pandas, inspect shape/columns
3. Standardize column names
4. Load dataframes into an in-memory SQLite database as `matches` and `deliveries` tables
5. Run SQL queries across six analysis sections (below)
6. Export all queries to `project2_queries.sql`
7. Save key outputs as screenshots and CSVs for reporting

## 6. Database Tables
| Table | Description | Key Columns |
|---|---|---|
| `matches` | One row per match | `match_id`, `season`, `city`, `venue`, `team1`, `team2`, `toss_decision`, `winner` |
| `deliveries` | One row per ball bowled | `match_id`, `inning`, `over_no`, `batting_team`, `bowling_team`, `batter`, `bowler`, `batsman_runs`, `total_runs`, `player_dismissed`, `dismissal_kind` |

## 7. Key SQL Queries
- Matches by season, city, toss decision
- Matches played / won / win % by team (CTE + join)
- Top 10 run scorers, six-hitters, four-hitters
- Top 10 wicket takers, most dot balls conceded
- Matches hosted and average first-innings score by venue
- KKR matches played/won, win % by season, top batters, top bowlers, performance by venue
- Top KKR run scorer and wicket taker per season (window function: `RANK() OVER (PARTITION BY season ...)`)

Full query set: [`project2_queries.sql`](./project2_queries.sql)

## 8. Key Insights
> ⚠️ **PLACEHOLDER — replace with your actual Colab output before submitting or publishing.**

- Highest win-percentage team overall: **[fill in from Query B3 output]**
- Top all-time run scorer: **[fill in from Query C1 output]**
- Top all-time wicket taker: **[fill in from Query D1 output]**
- Venue with highest average first-innings score: **[fill in from Query E2 output]**
- KKR overall win percentage: **[fill in from Query F1/F4 output]**
- KKR's best season by win %: **[fill in from Query F4 output]**
- KKR's best-performing venue: **[fill in from Query F7 output]**
- KKR's all-time top run scorer: **[fill in from Query F5 output]**
- KKR's all-time top wicket taker: **[fill in from Query F6 output]**

## 9. Screenshots
See [`screenshots/`](./screenshots) for output captures of:
1. Row counts (matches, deliveries)
2. Matches won by team
3. Win percentage by team
4. Top 10 run scorers
5. Top 10 wicket takers
6. Average first-innings score by venue
7. KKR wins by season
8. KKR win percentage by season
9. Top KKR batters
10. Top KKR bowlers
11. KKR performance by venue
12. Top KKR batter per season

## 10. How to Run the Notebook
1. Open `Project2_Sports_Analytics_SQL.ipynb` in Google Colab
2. Run cells in order — Step 1 (upload) requires `matches.csv` and `deliveries.csv` in the same session
3. All SQL queries run against the in-memory SQLite database seeded from the two CSVs
4. Re-running Cell 42 regenerates `project2_queries.sql`

## Repository Structure
```
Growfinix-Sports-Analytics-SQL/
├── Project2_Sports_Analytics_SQL.ipynb
├── matches.csv
├── deliveries.csv
├── project2_queries.sql
├── README.md
├── screenshots/
└── Project_2_Report.docx
```
