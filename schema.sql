-- ============================================
-- IPL Analytics Database — Schema
-- ============================================
-- NOTE: Original file had table names "Teamss" / "Playerss"
-- (typo'd with a trailing extra "s") while every FOREIGN KEY
-- and every query in the file referenced "Teams" / "Players".
-- That mismatch would make every FK and every SELECT fail with
-- "table doesn't exist". Renamed here to Teams / Players so the
-- whole script is internally consistent and actually runs.

CREATE DATABASE IF NOT EXISTS IPL_DB;
USE IPL_DB;

-- 1. TEAMS
CREATE TABLE Teams (
    team_id    INT PRIMARY KEY,
    team_name  VARCHAR(50),
    short_name VARCHAR(10)
);

-- 2. PLAYERS
CREATE TABLE Players (
    player_id   INT PRIMARY KEY,
    player_name VARCHAR(50),
    role        VARCHAR(30),
    team_id     INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

-- 3. VENUES
CREATE TABLE Venues (
    venue_id   INT PRIMARY KEY,
    venue_name VARCHAR(100),
    city       VARCHAR(50)
);

-- 4. MATCHES
CREATE TABLE Matches (
    match_id      INT PRIMARY KEY,
    match_date    DATE,
    team1_id      INT,
    team2_id      INT,
    venue_id      INT,
    toss_winner   INT,
    toss_decision VARCHAR(10),
    winner_id     INT,
    win_type      VARCHAR(10),
    win_margin    INT,
    FOREIGN KEY (team1_id)    REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id)    REFERENCES Teams(team_id),
    FOREIGN KEY (venue_id)    REFERENCES Venues(venue_id),
    FOREIGN KEY (toss_winner) REFERENCES Teams(team_id),
    FOREIGN KEY (winner_id)   REFERENCES Teams(team_id)
);

-- 5. MATCH STATISTICS
CREATE TABLE MatchStats (
    match_id INT,
    team_id  INT,
    runs     INT,
    wickets  INT,
    overs    DECIMAL(4,1),
    PRIMARY KEY (match_id, team_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (team_id)  REFERENCES Teams(team_id)
);
