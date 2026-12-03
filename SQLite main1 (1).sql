-- TOPIC 1: SELECT

-- Q1. Show all Snitch sales records
SELECT *
FROM "Snitch_Fashion_Sales_Uncleaned";

-- Q2. Show product name, category and price
SELECT Product_Name, Product_Category, Unit_Price
FROM "Snitch_Fashion_Sales_Uncleaned";

-- Q3. Show order ID, city and profit
SELECT Order_ID, City, Profit
FROM "Snitch_Fashion_Sales_Uncleaned";


-- TOPIC 2: DISTINCT
-- 
-- 
-- Q4. Which product categories are present?
SELECT DISTINCT Product_Category
FROM "Snitch_Fashion_Sales_Uncleaned";

-- Q5. Which cities are present?
SELECT DISTINCT City
FROM "Snitch_Fashion_Sales_Uncleaned";

-- Q6. Which customer segments are present?
SELECT DISTINCT Segment
FROM "Snitch_Fashion_Sales_Uncleaned";

-- Q7. Which city and segment combinations exist?
SELECT DISTINCT City, Segment
FROM "Snitch_Fashion_Sales_Uncleaned";


-- TOPIC 3: ALIASES

-- Q8. Rename product name and unit price in the output
SELECT Product_Name AS "PRODUCT_NAME",
       Unit_Price AS "PRICE"
FROM "Snitch_Fashion_Sales_Uncleaned";


-- TOPIC 4: WHERE AND COMPARISON OPERATORS

-- Q9. Show all records from the Accessories category
SELECT Product_Name, Product_Category, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Product_Category = 'Accessories';

-- Q10. Show records from Mumbai
SELECT Order_ID, Product_Name, City, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE City = 'Mumbai';

-- Q11. Show records where profit is greater than 1000
SELECT Product_Name, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Profit > 1000;

-- Q12. Show records where unit price is 1000 or more
SELECT Product_Name, Unit_Price
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Unit_Price >= 1000;

-- Q13. Show products that are not in the Accessories category
SELECT Product_Name, Product_Category
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Product_Category != 'Accessories';


-- TOPIC 5: AND, OR AND NOT

-- Q14. Show Mumbai records where profit is above 1000
SELECT Order_ID, Product_Name, City, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE City = 'Mumbai' AND Profit > 1000;

-- Q15. Show records from Mumbai or Delhi
SELECT Order_ID, Product_Name, City
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE City = 'Mumbai' OR City = 'Delhi';

-- Q16. Show records that are not from Mumbai and have profit above 1000
SELECT Order_ID, Product_Name, City, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE NOT City = 'Mumbai' AND Profit > 1000;


-- TOPIC 6: BETWEEN, IN AND NOT IN

-- Q17. Show records where profit is between 500 and 1500
SELECT Order_ID, Product_Name, Profit
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Profit BETWEEN 500 AND 1500;

-- Q18. Show records from Mumbai, Delhi or Bengaluru
SELECT Order_ID, Product_Name, City
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE City IN ('Mumbai', 'Delhi', 'Bengaluru');

-- Q19. Show records that are not from Mumbai or Delhi
SELECT Order_ID, Product_Name, City
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE City NOT IN ('Mumbai', 'Delhi');


-- OPTIONAL BASIC DATA CHECKS
-- IS NULL is a simple way to find missing values.

-- Q20. Find records where Units_Sold is missing
SELECT Order_ID, Product_Name, Units_Sold
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE Units_Sold IS NULL;

-- Q21. Find records where discount is missing
-- The column name contains %, so put it inside double quotes.
SELECT Order_ID, Product_Name, discount
FROM "Snitch_Fashion_Sales_Uncleaned"
WHERE discount IS NULL;