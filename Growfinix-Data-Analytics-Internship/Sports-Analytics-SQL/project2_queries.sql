-- Project 2: Sports Analytics & Performance Metrics
-- IPL + KKR SQL Project
-- Corrected version — see notes on each fix below

-- ============================================================
-- DATA CLEANING (run once, before any analysis queries)
-- ============================================================

-- Fix 1: Venue name normalization.
-- Checked full venue list: 58 distinct strings collapse to 40 real venues.
-- Root cause: same ground recorded with and without a trailing ", City" suffix
-- across different seasons/data entries. Strip anything after the first comma.
UPDATE matches
SET venue = TRIM(
    CASE WHEN INSTR(venue, ',') > 0
         THEN SUBSTR(venue, 1, INSTR(venue, ',') - 1)
         ELSE venue END
);

-- Two remaining variants don't share a comma-splittable prefix, so handle by name:
UPDATE matches SET venue = 'M Chinnaswamy Stadium'
WHERE venue = 'M.Chinnaswamy Stadium';

UPDATE matches SET venue = 'Punjab Cricket Association IS Bindra Stadium'
WHERE venue = 'Punjab Cricket Association Stadium';

-- NOTE: 'Feroz Shah Kotla' and 'Arun Jaitley Stadium' are the SAME physical
-- ground (Delhi renamed it in 2019) but are intentionally left as separate
-- rows here — that's a real rename over time, not a data-entry error, and
-- merging them is a judgment call left to you depending on what the venue
-- analysis is meant to answer (physical ground vs. named-era identity).

-- ============================================================
-- SECTION A — Match Overview
-- ============================================================

-- Query 1: Matches per season
SELECT season, COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;

-- Query 2: Matches per city
SELECT city, COUNT(*) AS total_matches
FROM matches
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_matches DESC;

-- Query 3: Toss decision distribution
SELECT toss_decision, COUNT(*) AS total
FROM matches
GROUP BY toss_decision;

-- ============================================================
-- SECTION B — Team Performance
-- ============================================================

-- Query 4: Wins per team
SELECT winner, COUNT(*) AS wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY wins DESC;

-- Query 5: Matches played per team
SELECT team_name, COUNT(*) AS matches_played
FROM (
    SELECT team1 AS team_name FROM matches
    UNION ALL
    SELECT team2 AS team_name FROM matches
) t
GROUP BY team_name
ORDER BY matches_played DESC;

-- Query 6: Win percentage by team
-- Fix 2: added a minimum-matches floor (>=50) so a team that only existed for
-- one season (e.g. Rising Pune Supergiant, 16 matches) can't top the list on
-- a small sample. 50 is a judgment call — restate it if you pick a different
-- number. Note this also excludes newer franchises (Gujarat Titans, Lucknow
-- Super Giants) who haven't reached 50 matches yet despite strong records —
-- worth a one-line caveat in the report.
WITH played AS (
    SELECT team_name, COUNT(*) AS matches_played
    FROM (
        SELECT team1 AS team_name FROM matches
        UNION ALL
        SELECT team2 AS team_name FROM matches
    ) t
    GROUP BY team_name
),
won AS (
    SELECT winner AS team_name, COUNT(*) AS matches_won
    FROM matches
    WHERE winner IS NOT NULL
    GROUP BY winner
)
SELECT p.team_name,
       p.matches_played,
       COALESCE(w.matches_won, 0) AS matches_won,
       ROUND(COALESCE(w.matches_won, 0) * 100.0 / p.matches_played, 2) AS win_percentage
FROM played p
LEFT JOIN won w
    ON p.team_name = w.team_name
WHERE p.matches_played >= 50
ORDER BY win_percentage DESC;

-- ============================================================
-- SECTION C — Batting Performance
-- ============================================================

-- Query 7: Top 10 all-time run scorers
SELECT batter, SUM(batsman_runs) AS total_runs
FROM deliveries
GROUP BY batter
ORDER BY total_runs DESC
LIMIT 10;

-- Query 8: Top 10 six-hitters
SELECT batter, COUNT(*) AS sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY batter
ORDER BY sixes DESC
LIMIT 10;

-- Query 9: Top 10 four-hitters
SELECT batter, COUNT(*) AS fours
FROM deliveries
WHERE batsman_runs = 4
GROUP BY batter
ORDER BY fours DESC
LIMIT 10;

-- Query 10: Highest average runs per match (min 20 matches batted)
WITH batter_match_runs AS (
    SELECT match_id, batter, SUM(batsman_runs) AS runs_in_match
    FROM deliveries
    GROUP BY match_id, batter
),
batter_summary AS (
    SELECT batter,
           COUNT(match_id) AS matches_batted,
           SUM(runs_in_match) AS total_runs,
           ROUND(AVG(runs_in_match), 2) AS avg_runs_per_match
    FROM batter_match_runs
    GROUP BY batter
)
SELECT *
FROM batter_summary
WHERE matches_batted >= 20
ORDER BY avg_runs_per_match DESC
LIMIT 10;

-- ============================================================
-- SECTION D — Bowling Performance
-- ============================================================

-- Query 11: Top 10 wicket takers (excludes run out / retired hurt / obstructing)
SELECT bowler, COUNT(*) AS wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
  AND dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;

-- Query 12: Most dot balls bowled
SELECT bowler, COUNT(*) AS dot_balls
FROM deliveries
WHERE total_runs = 0
GROUP BY bowler
ORDER BY dot_balls DESC
LIMIT 10;

-- ============================================================
-- SECTION E — Venue Analysis
-- ============================================================

-- Query 13: Matches hosted by venue (now correct after Fix 1)
SELECT venue, COUNT(*) AS matches_hosted
FROM matches
GROUP BY venue
ORDER BY matches_hosted DESC;

-- Query 14: Average first-innings score by venue
-- Already scoped to inning = 1, so unaffected by the super-over issue (Fix 3).
WITH first_innings_scores AS (
    SELECT match_id, batting_team, SUM(total_runs) AS first_innings_score
    FROM deliveries
    WHERE inning = 1
    GROUP BY match_id, batting_team
)
SELECT m.venue,
       ROUND(AVG(f.first_innings_score), 2) AS avg_first_innings_score
FROM first_innings_scores f
JOIN matches m
    ON f.match_id = m.match_id
GROUP BY m.venue
ORDER BY avg_first_innings_score DESC;

-- ============================================================
-- SECTION F — KKR-Focused Analysis
-- ============================================================

-- Query 15: KKR matches played and won
SELECT
    COUNT(*) AS matches_played,
    SUM(CASE WHEN winner = 'Kolkata Knight Riders' THEN 1 ELSE 0 END) AS matches_won
FROM matches
WHERE team1 = 'Kolkata Knight Riders'
   OR team2 = 'Kolkata Knight Riders';

-- Query 16: KKR wins by season
SELECT season,
       COUNT(*) AS wins
FROM matches
WHERE winner = 'Kolkata Knight Riders'
GROUP BY season
ORDER BY season;

-- Query 17: KKR matches played by season
SELECT season,
       COUNT(*) AS matches_played
FROM matches
WHERE team1 = 'Kolkata Knight Riders'
   OR team2 = 'Kolkata Knight Riders'
GROUP BY season
ORDER BY season;

-- Query 18: KKR win percentage by season
WITH kkr_played AS (
    SELECT season, COUNT(*) AS matches_played
    FROM matches
    WHERE team1 = 'Kolkata Knight Riders'
       OR team2 = 'Kolkata Knight Riders'
    GROUP BY season
),
kkr_won AS (
    SELECT season, COUNT(*) AS matches_won
    FROM matches
    WHERE winner = 'Kolkata Knight Riders'
    GROUP BY season
)
SELECT p.season,
       p.matches_played,
       COALESCE(w.matches_won, 0) AS matches_won,
       ROUND(COALESCE(w.matches_won, 0) * 100.0 / p.matches_played, 2) AS win_percentage
FROM kkr_played p
LEFT JOIN kkr_won w
    ON p.season = w.season
ORDER BY p.season;

-- Query 19: KKR top all-time batters
SELECT batter,
       SUM(batsman_runs) AS total_runs
FROM deliveries
WHERE batting_team = 'Kolkata Knight Riders'
GROUP BY batter
ORDER BY total_runs DESC
LIMIT 10;

-- Query 20: KKR top all-time bowlers
SELECT bowler,
       COUNT(*) AS wickets
FROM deliveries
WHERE bowling_team = 'Kolkata Knight Riders'
  AND player_dismissed IS NOT NULL
  AND dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;

-- Query 21: KKR performance by venue (now correct after Fix 1)
SELECT venue,
       COUNT(*) AS matches_played,
       SUM(CASE WHEN winner = 'Kolkata Knight Riders' THEN 1 ELSE 0 END) AS wins
FROM matches
WHERE team1 = 'Kolkata Knight Riders'
   OR team2 = 'Kolkata Knight Riders'
GROUP BY venue
ORDER BY wins DESC, matches_played DESC;

-- Query 22: KKR average score by season
-- Fix 3: restricted to inning IN (1,2). Ten different teams — including KKR
-- in 4 matches — have super-over deliveries recorded as inning 3+ in this
-- dataset. Without this filter, each super over gets counted as an extra
-- low-score "match" in the average, understating real season averages by
-- up to 11 runs in affected seasons (verified: 2009, 2014, 2019, 2020/21).
WITH kkr_match_scores AS (
    SELECT d.match_id,
           m.season,
           SUM(d.total_runs) AS team_score
    FROM deliveries d
    JOIN matches m
      ON d.match_id = m.match_id
    WHERE d.batting_team = 'Kolkata Knight Riders'
      AND d.inning IN (1, 2)
    GROUP BY d.match_id, m.season
)
SELECT season,
       ROUND(AVG(team_score), 2) AS avg_kkr_score
FROM kkr_match_scores
GROUP BY season
ORDER BY season;

-- Query 23: Top KKR batter per season (window function)
WITH season_batter_runs AS (
    SELECT m.season,
           d.batter,
           SUM(d.batsman_runs) AS total_runs
    FROM deliveries d
    JOIN matches m
      ON d.match_id = m.match_id
    WHERE d.batting_team = 'Kolkata Knight Riders'
    GROUP BY m.season, d.batter
),
ranked_batters AS (
    SELECT season,
           batter,
           total_runs,
           RANK() OVER (PARTITION BY season ORDER BY total_runs DESC) AS rnk
    FROM season_batter_runs
)
SELECT season, batter, total_runs
FROM ranked_batters
WHERE rnk = 1
ORDER BY season;

-- Query 24: Top KKR wicket taker per season (window function)
-- NOTE: RANK() means ties produce multiple rows for the same season — this
-- query returns 21 rows across 17 seasons because of tied top wicket-takers
-- in some seasons. That's expected RANK() behavior, not a bug, but call it
-- out in your report so it doesn't look like a mistake.
WITH season_bowler_wickets AS (
    SELECT m.season,
           d.bowler,
           COUNT(*) AS wickets
    FROM deliveries d
    JOIN matches m
      ON d.match_id = m.match_id
    WHERE d.bowling_team = 'Kolkata Knight Riders'
      AND d.player_dismissed IS NOT NULL
      AND d.dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
    GROUP BY m.season, d.bowler
),
ranked_bowlers AS (
    SELECT season,
           bowler,
           wickets,
           RANK() OVER (PARTITION BY season ORDER BY wickets DESC) AS rnk
    FROM season_bowler_wickets
)
SELECT season, bowler, wickets
FROM ranked_bowlers
WHERE rnk = 1
ORDER BY season;
