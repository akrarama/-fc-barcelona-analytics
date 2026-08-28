SELECT COUNT (*) AS EL_CLASSICO

FROM laliga_matches
WHERE 
    (home_team = 'Barcelona' AND away_team = 'Real Madrid')
    OR
    (home_team = 'Real Madrid' AND away_team = 'Barcelona');