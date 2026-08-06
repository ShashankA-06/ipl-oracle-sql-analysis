# IPL Cricket Data Analysis — Oracle SQL Project

A SQL-based data analysis project exploring IPL (Indian Premier League) match data, built and executed on **Oracle Live SQL**.

## 📌 Project Overview
This project uses real IPL match data to answer cricket analytics questions using SQL, covering:

- **Joins** (INNER JOIN between matches and a teams lookup table)
- **Subqueries & Nested Queries** (correlated and non-correlated)
- **Aggregate Functions** (SUM, COUNT, AVG, GROUP BY, HAVING)
- **Window Functions** (RANK, ROW_NUMBER, running totals with PARTITION BY)

## 🗂️ Dataset
- Source: [IPL year-wise dataset 08-26 — Kaggle](https://www.kaggle.com/datasets/yusufmurtaza01/ipl-dataset-year-wise)
- Files used: `ipl_matches_2008.csv` through `ipl_matches_2026.csv` (1,243 matches across 19 seasons)
- License: Public dataset, used here for educational/portfolio purposes only

## 🗃️ Files in this Repository
| File | Description |
|---|---|
| `00_how_to_run.md` | Step-by-step guide to run this project on Oracle Live SQL |
| `01_schema.sql` | Creates the `matches` and `teams` tables |
| `02_insert_matches_batch1_2008_2012.sql` | Match data, seasons 2008–2012 (322 matches) |
| `02_insert_matches_batch2_2013_2017.sql` | Match data, seasons 2013–2017 (314 matches) |
| `02_insert_matches_batch3_2018_2022.sql` | Match data, seasons 2018–2022 (314 matches) |
| `02_insert_matches_batch4_2023_2026.sql` | Match data, seasons 2023–2026 (293 matches) |
| `03_insert_teams.sql` | Populates a `teams` lookup table (team name + short code) used to demonstrate joins |
| `04_analysis_queries.sql` | 15 business-question queries organized by SQL concept |

## 🏏 Example Business Questions Answered
- Which team won the most matches in the 2026 season?
- What is the average winning margin across the season?
- Which players won the most Player-of-the-Match awards?
- Did teams that won the toss also win the match more often?
- How does each team's win count compare to the league average?

## ⚙️ How to Run
See `00_how_to_run.md` for full step-by-step instructions. In short:
1. Create a free account on [Oracle Live SQL](https://livesql.oracle.com)
2. Run `01_schema.sql`, then `02_insert_matches_2026.sql`, then `03_insert_teams.sql`
3. Run the queries in `04_analysis_queries.sql` one at a time

## 🎯 Why This Project
Built to demonstrate practical SQL skills — joins, subqueries, aggregate functions, and window functions — applied to a real, publicly available dataset, as part of my transition into a Data Analyst role.

## 🔧 Tools Used
- Oracle Live SQL
- SQL (Oracle PL/SQL dialect)
- Python (used to convert the raw CSV into SQL INSERT statements)

---
**Author:** Shashank Anandan
[LinkedIn](https://linkedin.com/in/shashank-anandan) • [GitHub](https://github.com/ShashankA-06)
