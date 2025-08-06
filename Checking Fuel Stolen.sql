
WITH MultiVendorVehicles AS (
    SELECT Vehicle, Area, Vehicle_Type
    FROM OA.FuelData
    WHERE MONTH(Date) = 6
    GROUP BY Vehicle, Area, Vehicle_Type
    HAVING COUNT(DISTINCT Vendor) >= 2
)


SELECT f.Vehicle, f.Area, f.Vehicle_Type , f.Amount, f.Vendor , f.Date , f.Current_mileage ,
		Lag(Current_mileage)over(partition by f.Vehicle order by Date DESC) - Current_mileage as Distance
FROM OA.FuelData f
INNER JOIN MultiVendorVehicles mv
    ON f.Vehicle = mv.Vehicle
    AND f.Area = mv.Area
    AND f.Vehicle_Type = mv.Vehicle_Type
WHERE MONTH(f.Date) = 6 
ORDER BY f.Vehicle,  f.Date DESC;
