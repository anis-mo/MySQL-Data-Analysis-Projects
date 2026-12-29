-- SQL Project - DATA Cleaning

SELECT *
FROM
automobile_market_analytics;

-- first thing we need to do is create a staging table. This is the one we will work in and clean the data. We want a table with the raw data in case something happens

CREATE TABLE automobile_market_analytics_staging LIKE
automobile_market_analytics;

INSERT INTO automobile_market_analytics_staging
SELECT *
FROM
automobile_market_analytics;

-- 1. Remove Duplicates
-- First let's check for duplicates

SELECT Make, Model, Year, Fuel_Type, Transmission, Engine_Size, Mileage, Horsepower, Torque,
       Owners, Accident_History, Service_History, Color, Body_Type, Drivetrain, Fuel_Efficiency, Location, Selling_Price,
       ROW_NUMBER() OVER (PARTITION BY Make, Model, Year, Fuel_Type, Transmission, Engine_Size, Mileage, Horsepower, Torque,
       Owners, Accident_History, Service_History, Color, Body_Type, Drivetrain, Fuel_Efficiency, Location, Selling_Price) AS row_num
FROM
automobile_market_analytics_staging;

-- After we check for duplicates let's move to the next step
-- 2. Standardize the data

SELECT Make, Model, Fuel_Type, Transmission, Service_History, Color, Body_Type, Drivetrain, Location
FROM
automobile_market_analytics_staging;

-- Let's look into data type

SELECT *
FROM
bank_marketing_staging_table;

-- Convert the balance column to DOUBLE for numerical calculations

SELECT DISTINCT(Fuel_Efficiency)
FROM
automobile_market_analytics_staging;

-- Replace invalid Fuel_Efficiency values with NULL before converting the column to DOUBLE

UPDATE automobile_market_analytics_staging
SET Fuel_Efficiency = NULL
WHERE Fuel_Efficiency = '';

ALTER TABLE automobile_market_analytics_staging
MODIFY Fuel_Efficiency DOUBLE;

-- 3. NULL and Blank values

SELECT *
FROM
automobile_market_analytics_staging
WHERE TRIM(Make) = ''
      OR TRIM(Model) = ''
      OR Year IS NULL
      OR TRIM(Fuel_Type) = ''
      OR TRIM(Transmission) = ''
      OR Engine_Size IS NULL
      OR Mileage IS NULL
      OR Horsepower IS NULL
      OR Torque IS NULL
      OR Owners IS NULL
      OR Accident_History IS NULL
      OR TRIM(Service_History) = ''
      OR TRIM(Color) = ''
      OR TRIM(Body_Type) = ''
      OR TRIM(Drivetrain) = ''
      OR Fuel_Efficiency IS NULL
      OR TRIM(Location) = ''
      OR Selling_Price IS NULL;
      
-- Identify rows containing empty values across all text columns

SELECT Make, Model, Fuel_Type, Transmission, Service_History, Color, Body_Type, Drivetrain, Location
FROM
automobile_market_analytics_staging;
       
UPDATE automobile_market_analytics_staging
SET Transmission = 'Unknown',
    Service_History = 'Unknown'
WHERE TRIM(Transmission) = ''
      OR TRIM(Service_History) = '';

-- 4. Remove unnecessary columns or rows

SELECT *
FROM
automobile_market_analytics_staging;

-- no unnecessary rows or columns, all is useful and important 




