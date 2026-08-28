SELECT 
    opponent,
    SUM(goals) AS  total_goals
FROM
    (
    SELECT 
    Away_team AS opponent,
    fthg AS goals 
    FROM laliga_matches
    WHERE Home_team ='Barcelona'
    UNION ALL
    SELECT 
    Home_team AS opponent,
    ftag AS goals 
    FROM laliga_matches
    WHERE Away_team ='Barcelona')  AS all_goals
GROUP BY opponent 
ORDER BY total_goals  DESC LIMIT 5