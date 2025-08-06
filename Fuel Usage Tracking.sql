Select Vehicle, Vehicle_Type , Area ,  Round((Max(Current_mileage) - Min(Current_mileage)) / (SUM(Quantity)),1) as Usage

From OA.FuelData

Where MONTH(Date) = 3 and Vehicle_Type IN (
    'Chevrolet Optera',
    'Suzuki',
    'Fiat Doblo',
    'Nissan (Dababa)',
    'DFSK',
    'Sokon',
    'Chevrolet (Dababa)',
    'Chevrolet Jumbo',
    'Mitsubishi Jumbo',
    'Fiat Ducato 8m³'
)
Group By Vehicle, Vehicle_Type, Area

having Round((Max(Current_mileage) - Min(Current_mileage)) / (SUM(Quantity)),1) <= 5