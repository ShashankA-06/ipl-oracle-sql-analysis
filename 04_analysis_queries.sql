-- ============================================================
-- IPL Cricket Data Analysis — Oracle SQL Project
-- File: 04_analysis_queries.sql
-- Purpose: Business-question queries demonstrating
--          Joins, Subqueries, Aggregate Functions, Window Functions
-- Run this AFTER 01_schema.sql, 02_insert_matches_2026.sql,
-- and 03_insert_teams.sql
-- ============================================================


-- ============================================================
-- SECTION 1: AGGREGATE FUNCTIONS
-- ============================================================

-- Q1. How many matches were played each season?
SELECT season, COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;

-- Q2. Which team has won the most matches?
SELECT winner, COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC;

-- Q3. Average winning margin (by runs), only for matches decided by runs
SELECT ROUND(AVG(win_by_runs), 1) AS avg_win_margin_runs
FROM matches
WHERE win_by_runs > 0;

-- Q4. Highest individual team innings score in the dataset
SELECT team1 AS team, team1_runs AS score, match_date
FROM matches
WHERE team1_runs = (SELECT MAX(team1_runs) FROM matches)
UNION
SELECT team2, team2_runs, match_date
FROM matches
WHERE team2_runs = (SELECT MAX(team2_runs) FROM matches);

-- Q5. Player-of-the-match award count (top 10)
SELECT player_of_match, COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC
FETCH FIRST 10 ROWS ONLY;


-- ============================================================
-- SECTION 2: JOINS
-- ============================================================

-- Q6. List matches with each team's short code (INNER JOIN to teams table)
SELECT m.match_id, m.match_date, t1.short_code AS team1_code, t2.short_code AS team2_code, m.winner
FROM matches m
INNER JOIN teams t1 ON m.team1 = t1.team_name
INNER JOIN teams t2 ON m.team2 = t2.team_name
ORDER BY m.match_date;

-- Q7. Win count per team using their short code (JOIN + GROUP BY)
SELECT t.short_code, t.team_name, COUNT(*) AS total_wins
FROM matches m
INNER JOIN teams t ON m.winner = t.team_name
GROUP BY t.short_code, t.team_name
ORDER BY total_wins DESC;

-- Q8. Matches where the toss winner did NOT win the match
SELECT match_id, match_date, toss_winner, winner
FROM matches
WHERE toss_winner <> winner;


-- ============================================================
-- SECTION 3: SUBQUERIES & NESTED QUERIES
-- ============================================================

-- Q9. Matches with a winning margin (by runs) greater than the overall average
SELECT match_id, match_date, team1, team2, winner, win_by_runs
FROM matches
WHERE win_by_runs > (
    SELECT AVG(win_by_runs) FROM matches WHERE win_by_runs > 0
)
ORDER BY win_by_runs DESC;

-- Q10. Team(s) with the single highest number of player-of-match awards
--      (correlated subquery using HAVING + MAX)
SELECT player_of_match, COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
HAVING COUNT(*) = (
    SELECT MAX(cnt) FROM (
        SELECT COUNT(*) AS cnt
        FROM matches
        WHERE player_of_match IS NOT NULL
        GROUP BY player_of_match
    )
);

-- Q11. Teams that batted first (team1) but never won batting first
SELECT DISTINCT team1
FROM matches m1
WHERE NOT EXISTS (
    SELECT 1 FROM matches m2
    WHERE m2.team1 = m1.team1
      AND m2.winner = m2.team1
);


-- ============================================================
-- SECTION 4: WINDOW FUNCTIONS
-- ============================================================

-- Q12. Rank teams by total wins
SELECT winner,
       COUNT(*) AS total_wins,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS win_rank
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner;

-- Q13. Number each match in chronological order within its season
SELECT match_id, season, match_date, team1, team2,
       ROW_NUMBER() OVER (PARTITION BY season ORDER BY match_date) AS match_seq_in_season
FROM matches
ORDER BY season, match_seq_in_season;

-- Q14. Running total of matches played, ordered by date, within each season
SELECT match_id, season, match_date,
       COUNT(*) OVER (PARTITION BY season ORDER BY match_date
                       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_match_count
FROM matches
ORDER BY season, match_date;

-- Q15. Compare each team's win count to the league average win count
SELECT winner,
       COUNT(*) AS total_wins,
       ROUND(AVG(COUNT(*)) OVER (), 1) AS league_avg_wins,
       COUNT(*) - ROUND(AVG(COUNT(*)) OVER (), 1) AS diff_from_avg
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC;
