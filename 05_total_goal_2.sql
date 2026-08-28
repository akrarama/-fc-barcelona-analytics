SELECT
    season,
    total_goals,
    SUM(total_goals) OVER (ORDER BY season) AS running_total
FROM (

SELECT
    season,
    total_goals,
    RANK() OVER (ORDER BY total_goals DESC) AS goal_rank
FROM (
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
WHERE home_team = 'Barcelona' 
    OR away_team = 'Barcelona'
 GROUP BY season
) AS season_goals
) AS season_goals
) AS season_goals 
ORDER BY season;