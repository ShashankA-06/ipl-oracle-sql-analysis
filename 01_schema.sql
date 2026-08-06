-- ============================================================
-- IPL Cricket Data Analysis — Oracle SQL Project
-- File: 01_schema.sql
-- Purpose: Create the MATCHES table matching the
--          "IPL year-wise dataset 08-26" (Kaggle) column structure
-- Run this first on Oracle Live SQL (https://livesql.oracle.com)
-- ============================================================

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE matches';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

CREATE TABLE matches (
    match_id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    match_date        DATE,
    season            NUMBER(4),
    city              VARCHAR2(50),
    venue             VARCHAR2(150),
    team1             VARCHAR2(50),
    team2             VARCHAR2(50),
    toss_winner       VARCHAR2(50),
    toss_decision     VARCHAR2(10),
    team1_runs        NUMBER,
    team1_wickets     NUMBER,
    team2_runs        NUMBER,
    team2_wickets     NUMBER,
    winner            VARCHAR2(50),
    result_type       VARCHAR2(20),
    win_by_runs       NUMBER,
    win_by_wickets    NUMBER,
    player_of_match   VARCHAR2(50),
    match_referee     VARCHAR2(50),
    umpire1           VARCHAR2(50),
    umpire2           VARCHAR2(50),
    tv_umpire         VARCHAR2(50),
    reserve_umpire    VARCHAR2(50),
    overs_limit       NUMBER,
    team1_players     VARCHAR2(1000),
    team2_players     VARCHAR2(1000)
);

-- ------------------------------------------------------------
-- TEAMS lookup table (used to demonstrate JOINs)
-- ------------------------------------------------------------
CREATE TABLE teams (
    team_id     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    team_name   VARCHAR2(50) UNIQUE,
    short_code  VARCHAR2(10)
);

CREATE INDEX idx_matches_season ON matches(season);
CREATE INDEX idx_matches_winner ON matches(winner);
