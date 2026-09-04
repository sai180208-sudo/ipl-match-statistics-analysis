# IPL Analytics SQL Project

A relational SQL project modeling IPL (Indian Premier League) cricket data — teams, players, venues, matches, and match statistics — with a set of analytical queries on top (wins by team, highest/average scores, venue usage, toss-vs-match-win correlation, biggest margins, and win percentages).

## Schema

```
Teams (team_id PK, team_name, short_name)
Venues (venue_id PK, venue_name, city)
Players (player_id PK, player_name, role, team_id FK -> Teams)
Matches (match_id PK, match_date, team1_id FK, team2_id FK, venue_id FK,
         toss_winner FK, toss_decision, winner_id FK, win_type, win_margin)
MatchStats (match_id FK, team_id FK, runs, wickets, overs — composite PK)
```

**Entity relationships**
- `Players.team_id` → `Teams.team_id`
- `Matches.team1_id` / `team2_id` / `toss_winner` / `winner_id` → `Teams.team_id`
- `Matches.venue_id` → `Venues.venue_id`
- `MatchStats.match_id` → `Matches.match_id`, `MatchStats.team_id` → `Teams.team_id`

## Repository structure

```
ipl-analytics-sql/
├── schema.sql               # CREATE DATABASE + table definitions with FKs
├── data/
│   └── seed_data.sql        # INSERT statements for all tables
├── queries/
│   └── analysis_queries.sql # 10 analytical queries
└── README.md
```

## How to run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < data/seed_data.sql
mysql -u root -p < queries/analysis_queries.sql
```

(Works on MySQL/MariaDB as written. For PostgreSQL, drop `CREATE DATABASE`/`USE` and connect to a pre-created database instead.)

## Analysis queries included

1. Total matches played
2. Wins per team
3. Highest individual team score
4. Average team score
5. Matches per venue
6. Matches where the toss winner also won the match
7. Matches won by runs
8. Matches won by wickets
9. Biggest winning margin
10. Team win percentage

## Fix applied to the original script

The original single-file script had `CREATE TABLE Teamss (...)` and `CREATE TABLE Playerss (...)` (typo'd with a doubled trailing "s"), but every `FOREIGN KEY REFERENCES` clause and every downstream query pointed at `Teams` / `Players` (no extra "s"). That mismatch meant the foreign keys — and every analysis query — would fail with a "table doesn't exist" error. This repo renames the tables to `Teams` and `Players` consistently throughout, and the corrected script has been tested end-to-end.

## License

MIT — see [LICENSE](LICENSE).
