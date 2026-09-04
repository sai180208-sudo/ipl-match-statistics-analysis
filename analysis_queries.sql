-- ============================================
-- IPL Analytics Database — Analysis Queries
-- Run after schema.sql and data/seed_data.sql
-- ============================================
USE IPL_DB;

-- 1. TOTAL MATCHES
SELECT COUNT(*) AS Total_Matches
FROM Matches;

-- 2. TEAM WINS
SELECT t.team_name, COUNT(m.match_id) AS Wins
FROM Teams t
LEFT JOIN Matches m ON t.team_id = m.winner_id
GROUP BY t.team_id, t.team_name
ORDER BY Wins DESC;

-- 3. HIGHEST TEAM SCORE
SELECT t.team_name, MAX(s.runs) AS Highest_Score
FROM MatchStats s
JOIN Teams t ON s.team_id = t.team_id
GROUP BY t.team_id, t.team_name
ORDER BY Highest_Score DESC;

-- 4. AVERAGE TEAM SCORE
SELECT t.team_name, ROUND(AVG(s.runs),2) AS Average_Score
FROM MatchStats s
JOIN Teams t ON s.team_id = t.team_id
GROUP BY t.team_id, t.team_name
ORDER BY Average_Score DESC;

-- 5. VENUE-WISE MATCHES
SELECT v.venue_name, COUNT(m.match_id) AS Matches
FROM Venues v
LEFT JOIN Matches m ON v.venue_id = m.venue_id
GROUP BY v.venue_id, v.venue_name
ORDER BY Matches DESC;

-- 6. TOSS WINNER ALSO WON MATCH
SELECT COUNT(*) AS Toss_And_Match_Wins
FROM Matches
WHERE toss_winner = winner_id;

-- 7. RUN-WISE WINS
SELECT COUNT(*) AS Run_Wins
FROM Matches
WHERE win_type = 'Runs';

-- 8. WICKET-WISE WINS
SELECT COUNT(*) AS Wicket_Wins
FROM Matches
WHERE win_type = 'Wickets';

-- 9. BIGGEST WINNING MARGIN
SELECT t.team_name, m.win_type, m.win_margin
FROM Matches m
JOIN Teams t ON m.winner_id = t.team_id
ORDER BY m.win_margin DESC
LIMIT 1;

-- 10. TEAM PERFORMANCE (win %)
SELECT t.team_name,
       COUNT(m.match_id) AS Matches_Won,
       ROUND(
           COUNT(m.match_id) * 100.0 /
           NULLIF((SELECT COUNT(*) FROM Matches x
                   WHERE x.team1_id = t.team_id OR x.team2_id = t.team_id), 0), 2
       ) AS Win_Percentage
FROM Teams t
LEFT JOIN Matches m ON t.team_id = m.winner_id
GROUP BY t.team_id, t.team_name
ORDER BY Win_Percentage DESC;
