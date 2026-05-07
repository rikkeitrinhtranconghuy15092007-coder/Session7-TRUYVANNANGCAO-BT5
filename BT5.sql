SELECT 
    title,
    price,
    ROUND(price - (SELECT AVG(price) FROM Courses), 2) AS Price_Difference
FROM Courses
ORDER BY Price_Difference DESC;