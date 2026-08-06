-- ============================================================
-- IPL Cricket Data Analysis — Oracle SQL Project
-- File: 03_insert_teams.sql
-- Purpose: Populate TEAMS lookup table (derived from match data)
-- Run this AFTER 01_schema.sql
-- ============================================================

INSERT INTO teams (team_name, short_code) VALUES ('Chennai Super Kings', 'CSK');
INSERT INTO teams (team_name, short_code) VALUES ('Delhi Capitals', 'DC');
INSERT INTO teams (team_name, short_code) VALUES ('Gujarat Titans', 'GT');
INSERT INTO teams (team_name, short_code) VALUES ('Kolkata Knight Riders', 'KKR');
INSERT INTO teams (team_name, short_code) VALUES ('Lucknow Super Giants', 'LSG');
INSERT INTO teams (team_name, short_code) VALUES ('Mumbai Indians', 'MI');
INSERT INTO teams (team_name, short_code) VALUES ('Punjab Kings', 'PBKS');
INSERT INTO teams (team_name, short_code) VALUES ('Rajasthan Royals', 'RR');
INSERT INTO teams (team_name, short_code) VALUES ('Royal Challengers Bengaluru', 'RCB');
INSERT INTO teams (team_name, short_code) VALUES ('Sunrisers Hyderabad', 'SRH');

COMMIT;