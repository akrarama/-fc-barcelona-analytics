SELECT
    season,
    total_goals,
    LAG(total_goals) OVER (ORDER BY season) AS prev_season_goals
FROM (
   SELECT 
season,
SUM(
    CASE 
        WHEN home_team = 'Barcelona' THEN fthg
        ELSE ftag END
        )AS total_goals 
FROM laliga_matches
WHERE home_team = 'BarcelonФa' 
    OR away_team = 'Barcelona'
 GROUP BY season
) AS season_goals
ORDER BY season;