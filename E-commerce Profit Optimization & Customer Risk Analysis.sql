SELECT * FROM SuperstoreDB.dbo.superstore

--Total Records
SELECT COUNT(*) AS Total_Records FROM superstoreDB.dbo.superstore

--Total Sales
SELECT SUM(Sales) AS Total_Sales FROM SuperstoreDB.DBO.superstore

--Total Profit
SELECT SUM(Profit) AS Total_Profit FROM SuperstoreDB.DBO.superstore


--Total Customers
SELECT COUNT(DISTINCT Customer_Name) AS Total_Customers FROM SuperstoreDB.dbo.superstore

--Date Range
SELECT 
    MIN(Order_Date) AS Start_Date,
    MAX(Order_Date) AS End_Date
FROM SuperstoreDB.dbo.superstore;

--NULL DATA
SELECT *
FROM SuperstoreDB.dbo.superstore
WHERE Sales IS NULL 
   OR Profit IS NULL 
   OR Customer_Name IS NULL

--Profit by region
SELECT 
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin
FROM SuperstoreDB.dbo.superstore
GROUP BY Region
ORDER BY Total_Profit ASC;

--Profit by Sub-Category
SELECT 
    Category,
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM SuperstoreDB.dbo.superstore
GROUP BY Category, Sub_Category
ORDER BY Total_Profit ASC;

--Profit Margin Upgrade
SELECT 
    Category,
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit)*100.0 / SUM(Sales), 2) AS Profit_Margin
FROM SuperstoreDB.dbo.superstore
GROUP BY Category, Sub_Category
ORDER BY Total_Profit ASC;


--Profit Margin(Region + Category)
SELECT 
    Region,
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit)*100.0 / SUM(Sales), 2) AS Profit_Margin
FROM SuperstoreDB.dbo.superstore
GROUP BY Region, Category
ORDER BY Total_Profit ASC;

--Discount impact
SELECT 
    Discount,
    AVG(Profit) AS Avg_Profit,
    COUNT(*) AS Orders_Count
FROM SuperstoreDB.dbo.superstore
GROUP BY Discount
ORDER BY Discount;

--Loss Making products
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM SuperstoreDB.dbo.superstore
GROUP BY Product_Name
ORDER BY Total_Profit ASC

--Customer Analysis
SELECT 
    Customer_Name,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM SuperstoreDB.dbo.superstore
GROUP BY Customer_Name
ORDER BY Total_Profit ASC

--Customer segmentation
SELECT 
    Customer_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit)*100.0 / SUM(Sales), 2) AS Profit_Margin,
    CASE 
        WHEN SUM(Profit) < 0 THEN 'Loss-Making'
        WHEN SUM(Profit) BETWEEN 0 AND 500 THEN 'Low Profit'
        ELSE 'High Value'
    END AS Customer_Type
FROM SuperstoreDB.dbo.superstore
GROUP BY Customer_Name
ORDER BY Total_Profit ASC;

--Ranking Customers
SELECT 
    Customer_Name,
    SUM(Profit) AS Total_Profit,
    RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank
FROM SuperstoreDB.dbo.superstore
GROUP BY Customer_Name;

--Running Profit Trend
SELECT 
    Order_Date,
    SUM(Profit) AS Daily_Profit,
    SUM(SUM(Profit)) OVER (ORDER BY Order_Date) AS Running_Profit
FROM SuperstoreDB.dbo.superstore
GROUP BY Order_Date
ORDER BY Order_Date;
