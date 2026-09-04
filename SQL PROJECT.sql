CREATE DATABASE IPL_DB;
USE IPL_DB;
SELECT * FROM Teamss;
-- 1. TEAMSS
CREATE TABLE Teamss(
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50),
    short_name VARCHAR(10)
);

INSERT INTO Teamss VALUES
(1,'Chennai Super Kings','CSK'),
(2,'Mumbai Indians','MI'),
(3,'Royal Challengers Bengaluru','RCB'),
(4,'Kolkata Knight Riders','KKR'),
(5,'Rajasthan Royals','RR'),
(6,'Sunrisers Hyderabad','SRH'),
(7,'Delhi Capitals','DC'),
(8,'Punjab Kings','PBKS');

-- 2. PLAYERS
CREATE TABLE Playerss(
    player_id INT PRIMARY KEY,
    player_name VARCHAR(50),
    role VARCHAR(30),
    team_id INT,
    FOREIGN KEY(team_id) REFERENCES Teams(team_id)
);
INSERT INTO Playerss VALUES
(1,'Ruturaj Gaikwad','Batsman',1),
(2,'Ravindra Jadeja','All Rounder',1),
(3,'MS Dhoni','Wicket Keeper',1),
(4,'Rohit Sharma','Batsman',2),
(5,'Suryakumar Yadav','Batsman',2),
(6,'Jasprit Bumrah','Bowler',2),
(7,'Virat Kohli','Batsman',3),
(8,'Faf du Plessis','Batsman',3),
(9,'Mohammed Siraj','Bowler',3),
(10,'Shubman Gill','Batsman',4),
(11,'Andre Russell','All Rounder',4),
(12,'Sunil Narine','All Rounder',4);
SELECT * FROM Playerss;
-- 3. VENUES
CREATE TABLE Venues(
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO Venues VALUES
(1,'M.A. Chidambaram Stadium','Chennai'),
(2,'Wankhede Stadium','Mumbai'),
(3,'M. Chinnaswamy Stadium','Bengaluru'),
(4,'Eden Gardens','Kolkata');
SELECT * FROM Venues;
-- 4. MATCHES
CREATE TABLE Matches(
    match_id INT PRIMARY KEY,
    match_date DATE,
    team1_id INT,
    team2_id INT,
    venue_id INT,
    toss_winner INT,
    toss_decision VARCHAR(10),
    winner_id INT,
    win_type VARCHAR(10),
    win_margin INT,
    FOREIGN KEY(team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY(team2_id) REFERENCES Teams(team_id),
    FOREIGN KEY(venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY(toss_winner) REFERENCES Teams(team_id),
    FOREIGN KEY(winner_id) REFERENCES Teams(team_id)
);

INSERT INTO Matches VALUES
(1,'2026-03-28',1,2,1,1,'Bat',1,'Runs',18),
(2,'2026-03-29',3,4,3,4,'Field',3,'Wickets',5),
(3,'2026-03-30',1,3,2,3,'Bat',3,'Runs',12),
(4,'2026-04-01',2,4,4,2,'Field',2,'Wickets',6),
(5,'2026-04-03',1,4,1,1,'Bat',1,'Runs',25),
(6,'2026-04-05',2,3,2,2,'Bat',2,'Runs',10);
SELECT * FROM Matches;
-- 5. MATCH STATISTICS
CREATE TABLE MatchStats(
    match_id INT,
    team_id INT,
    runs INT,
    wickets INT,
    overs DECIMAL(4,1),
    PRIMARY KEY(match_id,team_id),
    FOREIGN KEY(match_id) REFERENCES Matches(match_id),
    FOREIGN KEY(team_id) REFERENCES Teams(team_id)
);

INSERT INTO MatchStats VALUES
(1,1,178,6,20.0),(1,2,160,8,20.0),
(2,3,172,5,19.2),(2,4,167,10,20.0),
(3,1,165,8,20.0),(3,3,177,6,19.4),
(4,2,185,5,20.0),(4,4,180,7,20.0),
(5,1,195,4,20.0),(5,4,170,9,20.0),
(6,2,182,6,20.0),(6,3,172,8,20.0);
select * from MatchStats;
-- ============================================
-- ANALYSIS QUERIES
-- ============================================

-- 1. TOTAL MATCHES
SELECT COUNT(*) AS Total_Matches
FROM Matches;

-- 2. TEAM WINS
SELECT t.team_name, COUNT(m.match_id) AS Wins
FROM Teams t
LEFT JOIN Matches m ON t.team_id=m.winner_id
GROUP BY t.team_id,t.team_name
ORDER BY Wins DESC;

-- 3. HIGHEST TEAM SCORE
SELECT t.team_name, MAX(s.runs) AS Highest_Score
FROM MatchStats s
JOIN Teams t ON s.team_id=t.team_id
GROUP BY t.team_id,t.team_name
ORDER BY Highest_Score DESC;

-- 4. AVERAGE TEAM SCORE
SELECT t.team_name, ROUND(AVG(s.runs),2) AS Average_Score
FROM MatchStats s
JOIN Teams t ON s.team_id=t.team_id
GROUP BY t.team_id,t.team_name
ORDER BY Average_Score DESC;

-- 5. VENUE-WISE MATCHES
SELECT v.venue_name, COUNT(m.match_id) AS Matches
FROM Venues v
LEFT JOIN Matches m ON v.venue_id=m.venue_id
GROUP BY v.venue_id,v.venue_name
ORDER BY Matches DESC;

-- 6. TOSS WINNER ALSO WON MATCH
SELECT COUNT(*) AS Toss_And_Match_Wins
FROM Matches
WHERE toss_winner=winner_id;

-- 7. RUN-WISE WINS
SELECT COUNT(*) AS Run_Wins
FROM Matches
WHERE win_type='Runs';

-- 8. WICKET-WISE WINS
SELECT COUNT(*) AS Wicket_Wins
FROM Matches
WHERE win_type='Wickets';

-- 9. BIGGEST WINNING MARGIN
SELECT t.team_name,m.win_type,m.win_margin
FROM Matches m
JOIN Teams t ON m.winner_id=t.team_id
ORDER BY m.win_margin DESC
LIMIT 1;

-- 10. TEAM PERFORMANCE
SELECT t.team_name,
       COUNT(m.match_id) AS Matches_Won,
       ROUND(
       COUNT(m.match_id)*100.0 /
       NULLIF((SELECT COUNT(*) FROM Matches x
       WHERE x.team1_id=t.team_id OR x.team2_id=t.team_id),0),2)
       AS Win_Percentage
FROM Teams t
LEFT JOIN Matches m ON t.team_id=m.winner_id
GROUP BY t.team_id,t.team_name
ORDER BY Win_Percentage DESC;