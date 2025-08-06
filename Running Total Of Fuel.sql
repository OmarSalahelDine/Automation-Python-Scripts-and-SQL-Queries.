SELECT 
    MONTH(Date) as Month,
    ROUND(SUM(Amount), 0) as Total_Amount,
    ROUND(SUM(SUM(Amount)) OVER (
        ORDER BY YEAR(Date), MONTH(Date)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ), 0) as Running_Total
FROM OA.FuelData
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY YEAR(Date), MONTH(Date);