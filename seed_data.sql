-- ============================================
-- IPL Analytics Database — Seed Data
-- Run after schema.sql
-- ============================================
USE IPL_DB;

-- TEAMS
INSERT INTO Teams VALUES
(1,'Chennai Super Kings','CSK'),
(2,'Mumbai Indians','MI'),
(3,'Royal Challengers Bengaluru','RCB'),
(4,'Kolkata Knight Riders','KKR'),
(5,'Rajasthan Royals','RR'),
(6,'Sunrisers Hyderabad','SRH'),
(7,'Delhi Capitals','DC'),
(8,'Punjab Kings','PBKS');

-- PLAYERS
INSERT INTO Players VALUES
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

-- VENUES
INSERT INTO Venues VALUES
(1,'M.A. Chidambaram Stadium','Chennai'),
(2,'Wankhede Stadium','Mumbai'),
(3,'M. Chinnaswamy Stadium','Bengaluru'),
(4,'Eden Gardens','Kolkata');

-- MATCHES
INSERT INTO Matches VALUES
(1,'2026-03-28',1,2,1,1,'Bat',1,'Runs',18),
(2,'2026-03-29',3,4,3,4,'Field',3,'Wickets',5),
(3,'2026-03-30',1,3,2,3,'Bat',3,'Runs',12),
(4,'2026-04-01',2,4,4,2,'Field',2,'Wickets',6),
(5,'2026-04-03',1,4,1,1,'Bat',1,'Runs',25),
(6,'2026-04-05',2,3,2,2,'Bat',2,'Runs',10);

-- MATCH STATISTICS
INSERT INTO MatchStats VALUES
(1,1,178,6,20.0),(1,2,160,8,20.0),
(2,3,172,5,19.2),(2,4,167,10,20.0),
(3,1,165,8,20.0),(3,3,177,6,19.4),
(4,2,185,5,20.0),(4,4,180,7,20.0),
(5,1,195,4,20.0),(5,4,170,9,20.0),
(6,2,182,6,20.0),(6,3,172,8,20.0);
