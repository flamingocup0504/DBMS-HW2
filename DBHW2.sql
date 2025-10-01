-- DB Assignment 2
-- Mickey Alling
-- Dr. Forouraghi
-- September 30th, 2025

-- Query 1: Average Price of Foods at Each Restaurant

SELECT restaurants.name, AVG(foods.price)
FROM restaurants, serves, foods -- uses three tables: restaurants, serves, and foods
WHERE restaurants.restID = serves.restID -- the WHERE connects them as it links each restaurant to the foods it serves (restaurants.restID = serves.restID)
AND serves.foodID = foods.foodID -- it also links each food sale to its price 'serves.foodID = foods.foodID'
GROUP BY restaurants.name; -- GROUP BY restaurants.name groups the results by each restaurant, calculating AVG(foods.price) for each one

-- Query 2: Maximum Food Price at Each Restaurant

SELECT restaurants.name, MAX(foods.price) AS max_price  -- selects name of restaurant and the highest price of food 
FROM restaurants 
JOIN serves ON restaurants.restID = serves.restID -- JOIN connects restaurants to serves using restID
JOIN foods ON serves.foodID = foods.foodID -- JOIN connects serves to foods using foodID
GROUP BY restaurants.name -- groups the results by restaurant names and calculates MAX(price) for each one
ORDER BY max_price desc; -- orders the prices from highest to lowest for a cleaner look

-- Query 3: Count of Different Food Types Served at Each Restaurant 

SELECT restaurants.name, COUNT(DISTINCT foods.type) AS type_count -- shows the name of each restaurant, and counts how many foods they have, also renames the count column 
FROM restaurants
JOIN serves ON restaurants.restID = serves.restID -- connects the restaurants and serves tablem and matches each restaurant to the foods it serves using restID
JOIN foods ON serves.foodID = foods.foodID -- connects the serves table to the foods table, matching each food using foodID
GROUP BY restaurants.name -- Groups the results to give one row per restaurant
ORDER BY type_count desc; -- orders the count by using a cleaner look to list from most to least

-- Query 4: Average Price of Foods Served by Each Chef

SELECT chefs.name, AVG(foods.price) AS avg_price -- displays name of chef, calculates the average price of foods where that chef works, and labels result column as avg_price
FROM chefs -- starts the query from chefs table that contains details about the chef
JOIN works ON chefs.chefID = works.chefID -- connects each chef to the restaurants they work at using the works table, and matches the rows where the chefID is the same in both chefs and works
JOIN serves ON works.restID = serves.restID -- connects the restaurants to the foods they serve using serves table, and matches the rows where the restID is the same in works and serves 
JOIN foods ON serves.foodID = foods.foodID -- connects the served foods to their price and type using foods table, and matches the rows where foodID is the same 
GROUP BY chefs.name -- groups the results by chef name so the avg price is calculated per chef 
ORDER BY avg_price desc; 

-- Query 5: Find the Restaurant with the Highest Average Food Price 

SELECT restaurants.name, AVG(foods.price) AS avg_price -- shows the name of each restaurant and its avg food price 
FROM restaurants -- starts from restaurants table 
JOIN serves ON restaurants.restID = serves.restID -- connects each restaurant to the food it serves 
JOIN foods ON serves.foodID = foods.foodID -- connects each served food to its price 
GROUP BY restaurants.name -- groups the data so each row represents one restaurant
ORDER BY avg_price DESC -- sorts from highest to lowest avg price 
LIMIT 1; -- limits the result to one, returning the top result







