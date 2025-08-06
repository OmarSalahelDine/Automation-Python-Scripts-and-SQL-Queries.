SElECT MaterialName ,
	MaterialCategory,
	(Sum(Qty)/3) as Total,
	round(replace(Sum(Qty)/3 * 1.5,0,5),0) as Buffer_Ratio,
	MIN(UnitPrice) AS UnitPrice
FROM OA.warehouse_monthly_cost 
WHERE DocDate >= DATEADD(Month,-3,getdate()) 
Group By MaterialName ,	MaterialCategory
Order by 2 , 3 DESC






	
		
