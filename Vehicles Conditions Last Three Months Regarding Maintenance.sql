
--The Maintenance Cost of Vehicle Last Three Months From The Larget Amount to The Smallest Amount ( The Worsrt Vehicles Condition) 

With CTE AS ( 

	Select *

	From OA.maintenance	

	) 

	Select [Vplate Number], [Vehicle Type]  , [Maintenance Main Category] ,   Sum(Try_Cast(Amount as Int)) as Total_Amount 

	From CTE

	where TRY_CONVERT(Date,SubString(path,3,8)) >=  DATEADD(MONTH,-3,getdate()) and [Expense Category] = 'Vehicle Maintenance 车辆保养费' 

	Group By [Vplate Number] , [Vehicle Type] , [Maintenance Main Category]

	Having Sum(Try_Cast(Amount as Int)) Is not null and Sum(Try_Cast(Amount as Int)) > 100000

	Order By Total_Amount DESC



