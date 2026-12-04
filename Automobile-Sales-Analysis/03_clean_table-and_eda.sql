-- Let's create a new clean table after data cleaning to perform Exploratory Date Analysid (EDA)

CREATE TABLE automobile_market_analytics_clean LIKE 
automobile_market_analytics_staging;

INSERT INTO automobile_market_analytics_clean
SELECT *
FROM
automobile_market_analytics_staging;

-- After we create a new clean table le'ts drop the staging table

DROP TABLE 
automobile_market_analytics_staging; 

-- SQL Project - Exploratory Data Analysis (EDA)
-- 1. How many records are in the dataset ?
 
SELECT *
FROM
automobile_market_analytics_clean;
 
-- 2. How many unique car brands are there ?
 
SELECT DISTINCT(MAKE)
FROM
automobile_market_analytics_clean;
 
-- 3. How many unique car models are there ?

SELECT DISTINCT(Model)
FROM
automobile_market_analytics_clean;

-- 4. What is the minimum, maximum, and average selling price ?

SELECT MIN(Selling_Price) AS minimum_selling_price,
       MAX(Selling_Price) AS maximum_selling_price,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean;

-- 5. Which car brands have the highest average selling price ?

SELECT Make AS car_brands,
       ROUND(AVG(Selling_Price), 2) AS highest_average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY car_brands 
ORDER BY highest_average_selling_price DESC;

-- 6. Which car models have the highest average selling price ?

SELECT Model AS car_models,
       ROUND(AVG(Selling_Price), 2) AS highest_average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY car_models
ORDER BY highest_average_selling_price DESC;

-- 7. What are the top 10 most expensive cars ?

SELECT Make AS car_brands,
       Model AS car_models,
       ROUND(AVG(Selling_Price), 2) AS top_10_expensive_cars
FROM
automobile_market_analytics_clean
GROUP BY car_brands, 
         car_models
ORDER BY top_10_expensive_cars DESC
LIMIT 10;

-- 8. What are top 10 cheapest cars ?

SELECT Make AS car_brands,
       Model AS car_models,
       ROUND(AVG(Selling_Price), 2) AS top_10_expensive_cars
FROM
automobile_market_analytics_clean
GROUP BY car_brands, 
         car_models
ORDER BY top_10_expensive_cars ASC
LIMIT 10;

-- 9. Which car brand appears most frequently ?

SELECT Make AS car_brand, 
	   COUNT(Make) AS car_count
FROM
automobile_market_analytics_clean
GROUP BY car_brand
ORDER BY car_count DESC
LIMIT 1;

-- 10. Which car model appears most frequently ?

SELECT Model AS car_model, 
	   COUNT(Model) AS car_count
FROM
automobile_market_analytics_clean
GROUP BY car_model
ORDER BY car_count DESC
LIMIT 1;

-- 11. What is the average selling price by fuel type ?

SELECT Fuel_Type,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Fuel_Type;

-- 12. What is the average selling price by transmission ?

SELECT transmission,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Transmission;

-- 13. What is the average selling price by drivetrain ?

SELECT Drivetrain,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Drivetrain;

-- 14. What is the average fuel efficiency by fuel type ?

SELECT Fuel_Type,
       ROUND(AVG(Fuel_Efficiency), 2) AS average_fuel_efficiency
FROM
automobile_market_analytics_clean
GROUP BY Fuel_Type;

-- 15. What is the average engine size by brand ?

SELECT Make,
       ROUND(AVG(Engine_Size), 2) AS average_engine_size
FROM
automobile_market_analytics_clean
GROUP BY Make;

-- 16. Which cars have the highest horsepower ?

SELECT Make,
       Model,
       Horsepower AS highest_horsepower
FROM
automobile_market_analytics_clean
GROUP BY Make,
		 Model,
         highest_horsepower
ORDER BY highest_horsepower DESC;

-- 17. Which cars have the highest torque ?

SELECT Make,
       Model,
       Torque AS highest_torque
FROM
automobile_market_analytics_clean
GROUP BY Make,
		 Model,
         highest_torque
ORDER BY highest_torque DESC;

-- 18. Is there a relationship between horsepower and selling price ?

SELECT Make,
       Model,
       Horsepower,
       Selling_price
FROM
automobile_market_analytics_clean
ORDER BY Horsepower DESC;

-- 19. Is there a relationship between engine size and selling price ?

SELECT Make,
       Model,
       engine_size,
       selling_price
FROM
automobile_market_analytics_clean
ORDER BY engine_size DESC;

-- 20. How does accident history affects selling price ?

SELECT 
CASE 
    WHEN Accident_History = 1 THEN 'Accident'
	WHEN Accident_History = 0 THEN 'No Accident'
END
AS Accident_History,
ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Accident_History
ORDER BY average_selling_price DESC;

-- 21. How does service history effects selling price ?

SELECT Service_History,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Service_History
ORDER BY average_selling_price DESC;

-- 22. How does the number of previous owners affect selling price ?

SELECT Owners AS previous_owners,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY previous_owners
ORDER BY average_selling_price DESC;

-- 23. Which the body type has the highest average selling price ?

SELECT Body_Type,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Body_Type
ORDER BY average_selling_price DESC;

-- 24. What is the average selling price by manufacturing year ?

SELECT Year AS manifacturing_year,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY manifacturing_year
ORDER BY average_selling_price DESC;

-- 25. Which manifacturing year has the highest average selling price ?

SELECT Year AS manifacturing_year,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY manifacturing_year
ORDER BY average_selling_price DESC
LIMIT 1;

-- 26. How does mileage vary across manufactoring years ?

SELECT Year AS manufactoring_year,
       ROUND(AVG(Mileage), 2) AS average_mileage
FROM
automobile_market_analytics_clean
GROUP BY manufactoring_year
ORDER BY average_mileage DESC;

-- 27. Which location has the highest average selling price ?

SELECT Location,
       ROUND(AVG(Selling_Price), 2) AS average_selling_price
FROM
automobile_market_analytics_clean
GROUP BY Location
ORDER BY average_selling_price DESC
LIMIT 1;

-- 28. Which location has the most listed vehicles (excluding unkown locations) ?

SELECT Location,
       COUNT(*) AS number_of_listings
FROM
automobile_market_analytics_clean
WHERE Location <> 'Unknown'
GROUP BY Location
ORDER BY number_of_listings DESC
LIMIT  1;

-- 29. What is the distribution of vehicles by fuel type ?

SELECT COUNT(Model) AS number_of_vehicles,
       Fuel_type
FROM
automobile_market_analytics_clean
GROUP BY Fuel_Type
ORDER BY number_of_vehicles DESC;

-- 30. What is the distribution of vehicles by transmission (excluding unkown locations) ?

SELECT COUNT(Model) AS number_of_vehicles,
       Transmission
FROM
automobile_market_analytics_clean
WHERE Transmission <> 'Unknown'
GROUP BY Transmission
ORDER BY number_of_vehicles DESC;

-- 31. What is the distribution of vehicles by body type ?

SELECT COUNT(Model) AS number_of_vehicles,
       body_type
FROM
automobile_market_analytics_clean
GROUP BY body_type
ORDER BY number_of_vehicles DESC;

-- 32. What is the distribution of vehicles by drivetrain ?

SELECT COUNT(Model) AS number_of_vehicles,
       Drivetrain
FROM
automobile_market_analytics_clean
GROUP BY Drivetrain
ORDER BY number_of_vehicles DESC;

-- 33. Which brand offers the best average fuel efficiency ?

SELECT Make AS brand,
	   ROUND(AVG(Fuel_Efficiency), 2) AS average_fuel_efficiency
FROM
automobile_market_analytics_clean
GROUP BY brand
ORDER BY average_fuel_efficiency DESC
LIMIT 1;

-- 34. Which brand has the highest average horsepower ?

SELECT Make AS brand,
       ROUND(AVG(Horsepower), 2) AS highest_average_horsepower
FROM
automobile_market_analytics_clean
GROUP BY brand
ORDER BY highest_average_horsepower
LIMIT 1;

-- 35. Which brand has the highest average torque ?

SELECT Make AS brand,
       ROUND(AVG(torque), 2) AS highest_average_torque 
FROM
automobile_market_analytics_clean
GROUP BY brand
ORDER BY highest_average_torque DESC
LIMIT 1;

-- 36. Which cars provide the best fuel efficiency relative to engine size ?

SELECT Make,
       Model,
       Engine_Size,
       Fuel_Efficiency,
       ROUND((Fuel_Efficiency / Engine_Size), 2) AS fuel_efficiency_per_engine_size 
FROM
automobile_market_analytics_clean
ORDER BY fuel_efficiency_per_engine_size DESC;

-- 37. Which brands have the lowest average mileage ?

SELECT Make AS brands,
       ROUND(AVG(mileage), 2) AS lowest_average_mileage
FROM
automobile_market_analytics_clean
GROUP BY brands
ORDER BY lowest_average_mileage ASC;








       
       



 
 