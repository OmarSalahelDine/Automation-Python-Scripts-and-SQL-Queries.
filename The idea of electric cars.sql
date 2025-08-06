WITH FuelCTE AS( 
    SELECT vehicle, 
           RIGHT(LTRIM(RTRIM(Vehicle)), 4) AS Numbers, 
           Vehicle_Type,
           Area,
           MAX(Current_mileage) - MIN(Current_mileage) as DistanceKM, 
           round(SUM(Amount),0) as Fuel_Amount
    FROM OA.FuelData
    WHERE Vehicle_Type IN ('Suzuki','DFSK','Fiat Doblo') 
          AND [Date] >= DATEADD(MONTH, -3, GETDATE()) 
    GROUP BY vehicle, RIGHT(LTRIM(RTRIM(Vehicle)), 4), Vehicle_Type, Area
),
MaintenanceCTE AS (
    SELECT [Vplate Number], 
           RIGHT(LTRIM(RTRIM([Vplate Number])), 4) AS Numbers,
           [Vehicle Type],
           Area, 
           round(SUM([Net Amount]),0) As Maintenance_Amount
    FROM OA.maintenance
    WHERE [Cashier date] >= DATEADD(MONTH, -3, GETDATE()) 
          AND [Expense Category] IN (
              'Vehicle Repairing 车辆维修费',
              'Vehicle Maintenance 车辆保养费'
          )
    GROUP BY [Vplate Number], 
             RIGHT(LTRIM(RTRIM([Vplate Number])), 4),
             [Vehicle Type],
             Area
)
SELECT TOP 5
    F.Vehicle,
    F.Vehicle_Type,
    A.Area,
    F.DistanceKM,
    A.Maintenance_Amount,
    F.Fuel_Amount,
    A.Maintenance_Amount + F.Fuel_Amount as Total_Amount
FROM FuelCTE F
CROSS APPLY (
    SELECT Maintenance_Amount, M.Area, M.[Vehicle Type]
    FROM MaintenanceCTE M
    WHERE M.Numbers = F.Numbers
) A
ORDER BY A.Maintenance_Amount DESC;