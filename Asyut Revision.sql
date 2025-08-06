WITH MonthlyMileage AS (
    SELECT 
        Vehicle,
        Date,
        Current_mileage,
        YEAR(Date) AS Year,
        MONTH(Date) AS Month,
        ROW_NUMBER() OVER (PARTITION BY Vehicle ORDER BY Date ASC) AS First_Day,
        ROW_NUMBER() OVER (PARTITION BY Vehicle ORDER BY Date DESC) AS Last_Day
    FROM OA.FuelData
    WHERE  Area = '艾斯尤特 Asyut' and Month(Date) = 6 
	and Vehicle_Type in ('Chevrolet (Dababa)','Chevrolet Jumbo','Nissan (Dababa)','Mitsubishi Jumbo')
      AND MONTH(Date) = 6 
      
)
SELECT 
    Vehicle,
    (MAX(CASE WHEN Last_Day = 1 THEN Current_mileage END) - 
     MAX(CASE WHEN First_Day = 1 THEN Current_mileage END)) AS Distance_Km
FROM MonthlyMileage
GROUP BY Vehicle, Year, Month

----------------------------------------------------------------------------------------

--Warehouse

SELECT [Vplate Number] ,[Vehicle Type] , Area ,
	Sum(Quantity) AS Total_Gaso , Month([Exchange Date]) as Month

FROM OA.warehouse

WHERE Month([Exchange Date]) = 6 and Area = 'Asyut AG' 
	and Needs = 'Oil Change' and [Material type] = '5 L'
	

Group by [Vplate Number], [Vehicle Type] , Area , Month([Exchange Date])

Order By 4 DESC

----------------------------------------------------------------------------------------

--Maintenance

SELECT [Vplate Number] , [Vehicle Type] , Notes , Amount

FROM OA.maintenance

WHERE Notes like '%زيت%' and Month([Cashier date]) = 6
	and [Vehicle Type] in ('Chevrolet (Dababa)','Chevrolet Jumbo','Nissan (Dababa)','Mitsubishi Jumbo')
	and Area = '艾斯尤特 Asyut' 

