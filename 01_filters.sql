SELECT 
*
FROM laliga_matches
WHERE season = '2010-11'  AND
(home_team = 'Barcelona' OR
away_team = 'Barcelona');                    