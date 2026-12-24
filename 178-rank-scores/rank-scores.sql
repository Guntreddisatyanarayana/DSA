WITH orde AS (
    SELECT score,
           DENSE_RANK() OVER (ORDER BY score DESC) AS `rank`
    FROM Scores
)
SELECT score, `rank`
FROM orde
ORDER BY `rank` ASC;   