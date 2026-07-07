USE EV_Market_Analysis
GO

--QUERY 1
--Explore the dataset to understand its structure and available columns
SELECT * FROM Vehicle_Data;


--QUERY 2
--How many records (states) are available in the dataset?
SELECT COUNT(*) AS Total_States
FROM vehicle_data;

--QUERY 3
--Does the dataset contain any missing values that could affect the analysis?
SELECT
COUNT(State) AS State_Count,
COUNT(Electric_EV) AS EV_Count,
COUNT(Gasoline) AS Gasoline_Count,
COUNT(Compressed_Natural_Gas_CNG) AS CNG
FROM vehicle_data;


--QUERY 4
--create a reusable summary view containing the total number of registered vehicles for each state.
CREATE VIEW VehicleSummary AS

SELECT  State,  Electric_EV,  Plug_In_Hybrid_Electric_PHEV,  Hybrid_Electric_HEV,
Biodiesel,  Ethanol_Flex_E85, Compressed_Natural_Gas_CNG,  Propane,  Hydrogen,
Methanol,  Gasoline,  Diesel,  Unknown_Fuel,
 
(Electric_EV + Plug_In_Hybrid_Electric_PHEV + Hybrid_Electric_HEV + Biodiesel + Ethanol_Flex_E85 +
Compressed_Natural_Gas_CNG + Propane + Hydrogen + Methanol + Gasoline + Diesel + Unknown_Fuel)  AS Total_Vehicles

FROM vehicle_data;




--QUERY 5
--What percentage of registered vehicles in each state are Electric Vehicles, 
--plug-in hybrid Electric vehicles, HEVs, and Gasoline vehicles?

SELECT
State,
CAST(ROUND(Electric_EV*100.0/Total_Vehicles,2)AS DECIMAL(10,2)) AS EV_Percentage,

CAST(ROUND(Plug_In_Hybrid_Electric_PHEV*100.0/Total_Vehicles,2)AS DECIMAL(10,2)) AS PHEV_Percentage,

CAST(ROUND(Hybrid_Electric_HEV*100.0/Total_Vehicles,2)AS DECIMAL(10,2)) AS HEV_Percentage,

CAST(ROUND(Gasoline*100.0/Total_Vehicles,2)AS DECIMAL(10,2)) AS Gasoline_Percentage

FROM VehicleSummary
ORDER BY EV_Percentage DESC;




--QUERY 6
--Which 5 states have the highest EV adoption rate?
SELECT TOP 5

State, CAST(ROUND(Electric_EV*100.0/Total_Vehicles,2)AS DECIMAL(10,2))AS EV_Adoption

FROM VehicleSummary
ORDER BY EV_Adoption DESC;



--QUERY 7
--Which 5 states have the lowest EV adoption rate?
SELECT TOP 5
State, CAST(ROUND(Electric_EV*100.0/Total_Vehicles,2) AS decimal(10,2)) AS EV_Adoption

FROM VehicleSummary

ORDER BY EV_Adoption;



--QUERY 8
-- How does EV adoption compare across California, Texas, Florida, and New York?
SELECT
State, Electric_EV, CAST(ROUND(Electric_EV*100.0/Total_Vehicles,2)AS DECIMAL(10,2)) AS EV_Percentage

FROM VehicleSummary

WHERE State IN ('California', 'Texas', 'Florida', 'New York')

ORDER BY EV_Percentage DESC;



--QUERY 9
-- Which alternative fuel types have significant adoption, and which are niche across the United states?
SELECT
SUM(Biodiesel) AS Biodiesel,

SUM(Ethanol_Flex_E85) AS Ethanol,

SUM(Compressed_Natural_Gas_CNG) AS CNG,

SUM(Propane) AS Propane,

SUM(Hydrogen) AS Hydrogen,

SUM(Methanol) AS Methanol

FROM VehicleSummary;



--QUERY 10
--Which states have the largest number of registered vehicles?
SELECT 
State, Total_Vehicles

FROM VehicleSummary

ORDER BY Total_Vehicles DESC;



--QUERY 11
--Which states have the highest number of Electric vehicle?
SELECT TOP 10
State, Electric_EV

FROM VehicleSummary

ORDER BY Electric_EV DESC;
