----SQL Queries The Most Required To Retreive the Data 
----------Data of Maintenance-------------
Select * 

From OA.maintenance

Where path = ''

---------------------------------------
-----------Data Of warehouse---------------
Select *

From OA.warehouse

Where path = ''

--------------------------------------------
---------------Penalties on Specific Vehicle and Specific Date------
SELECT SUM(CAST(Amount AS INT))
FROM (
    SELECT 
        TRY_CAST(CONCAT(Year, '-', Month, '-', Day) AS DATE) AS MDate,
        [Vplate Number],
        Amount
    FROM OA.maintenance
    WHERE 
        [Vplate Number] LIKE '%9843%' 
        AND [Expense Category] = 'Vehicle Penalty 车辆罚款' 
        AND Year = 2025
) AS t1
WHERE MDate > '2025-01-18';
---------------The Usage of Materials of Warehouse---------------
Select MaterialName , MaterialCategory , Sum(Qty) as Total_Quantity

From OA.warehouse_monthly_cost 

Group by MaterialName , MaterialCategory

Order By Total_Quantity DESC

--------------------------------------------------------------------

----------------Fuel Comparison-------------------------------------

select vehicle, round(SUM(Amount),0) as Amount , 'Feb' as Month

From OA.FuelData

Where MONTH(Date) = 2

Group By vehicle

Union 

select vehicle, round(SUM(Amount),0) as Amount , 'Mar' as Month

From OA.FuelData

Where MONTH(Date) = 3

Group By vehicle

--------------------------------------------------------------------------------
------------Checking and Tracking The Stolen Fuel By Vendors---------------------

SELECT Distinct Vehicle 
FROM OA.FuelData
where month(Date) = 5
GROUP BY Vehicle 
HAVING COUNT(DISTINCT Vendor) >= 2;

--------------------------------------------------------------------------------