SELECT 
COUNT(CASE
WHEN  (home_team = 'Barcelona' AND FTR = 'H')
OR (away_team = 'Barcelona' AND FTR = 'A')
  THEN 1 END) AS wins,

COUNT(CASE
WHEN   FTR = 'D'
  THEN 1 END) AS draw,
COUNT(CASE
WHEN  (home_team = 'Barcelona' AND FTR = 'A')
OR (away_team = 'Barcelona' AND FTR = 'H')
  THEN 1 END) AS lose

FROM laliga_matches
WHERE 
    (home_team = 'Barcelona' AND away_team = 'Real Madrid')
    OR
    (home_team = 'Real Madrid' AND away_team = 'Barcelona');