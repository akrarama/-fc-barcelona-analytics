SELECT
    season,
    SUM(
        CASE 
            WHEN home_team = 'Barcelona' THEN fthg
            ELSE ftag END
        ) AS total_goals
FROM laliga_matches
WHERE home_team = 'Barcelona' 
    OR away_team = 'Barcelona'
GROUP BY season
ORDER BY total_goals DESC;