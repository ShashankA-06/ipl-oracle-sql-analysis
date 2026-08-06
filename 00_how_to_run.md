# How to Run This Project (Step by Step)

You don't need to write any SQL yourself — everything is ready to copy-paste. Just follow these steps in order.

## Step 1: Create a free Oracle Live SQL account
Go to https://livesql.oracle.com and sign up (free) if you haven't already.

## Step 2: Run the schema file
1. Open `01_schema.sql` in this project
2. Copy the entire contents
3. Paste into the Oracle Live SQL editor (worksheet)
4. Click **Run Script** (not just "Run" — Run Script handles the multiple statements correctly)
5. You should see "Table MATCHES created" and "Table TEAMS created"

## Step 3: Load the match data (4 batches)
Since there are 1,243 matches across 19 seasons, the data is split into 4 files so your browser doesn't choke on one giant paste.

1. Open `02_insert_matches_batch1_2008_2012.sql`, copy everything, paste into the worksheet, click **Run Script**
2. Wait for it to fully finish (Script Output will show many "1 row inserted" lines, ending in "Commit complete")
3. Clear the worksheet, then repeat with `02_insert_matches_batch2_2013_2017.sql`
4. Repeat with `02_insert_matches_batch3_2018_2022.sql`
5. Repeat with `02_insert_matches_batch4_2023_2026.sql`

**Run these one at a time, in order, and let each one fully finish before starting the next.**

## Step 4: Load the teams lookup table
1. Open `03_insert_teams.sql`
2. Copy, paste, **Run Script**

## Step 5: Verify everything loaded correctly
```sql
SELECT COUNT(*) FROM matches;
```
Should show **1243**.
```sql
SELECT COUNT(*) FROM teams;
```
Should show **10**.

## Step 6: Run the analysis queries
1. Open `04_analysis_queries.sql`
2. Run each query **one at a time** (highlight one query, click Run) so you can see and understand each result
3. This is the important part for interviews — actually look at what each query returns and make sure you can explain it in your own words

## Adding more seasons later (optional)
If you download more year files (e.g., `ipl_matches_2025.csv`, `ipl_matches_2024.csv`) from the same Kaggle dataset, send them to Claude and ask for another `02_insert_matches_[YEAR].sql` file — it can generate the INSERT statements the same way, so your project grows to cover multiple seasons.
