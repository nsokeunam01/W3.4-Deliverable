/*===============================================================
  File: EC_IT143_W3.4_us.sql
  Author: Nsokeunam david
  Date: Sep 20, 2025
  Description: SQL answers to AdventureWorks questions
  Runtime Estimate: < 5 seconds per query
================================================================*/

/*---------------------------------------------------------------
 Question 1 (Author: AdventureWorks Example)
 What is the list price of the most expensive product in Production.Product?
----------------------------------------------------------------*/
SELECT MAX(ListPrice) AS MostExpensivePrice
FROM Production.Product;


/*---------------------------------------------------------------
 Question 2 (Author: Abiodun Oloruntimilehin)
 How many distinct product categories exist in Production.ProductCategory?
----------------------------------------------------------------*/
SELECT COUNT(DISTINCT Name) AS DistinctCategories
FROM Production.ProductCategory;


/*---------------------------------------------------------------
 Question 3 (Author: David)
 Which salesperson in Sales.SalesPerson achieved the highest year-to-date sales 
 according to Sales.SalesOrderHeader?
----------------------------------------------------------------*/
SELECT TOP 1 sp.BusinessEntityID, p.FirstName, p.LastName,
       SUM(soh.SubTotal) AS TotalSales
FROM Sales.SalesPerson sp
JOIN Sales.SalesOrderHeader soh ON sp.BusinessEntityID = soh.SalesPersonID
JOIN Person.Person p ON sp.BusinessEntityID = p.BusinessEntityID
GROUP BY sp.BusinessEntityID, p.FirstName, p.LastName
ORDER BY TotalSales DESC;


/*---------------------------------------------------------------
 Question 4 (Author: Abiodun Oloruntimilehin)
 What is the name of the most expensive product in each subcategory?
----------------------------------------------------------------*/
SELECT psc.Name AS Subcategory, p.Name AS Product, p.ListPrice
FROM Production.Product p
JOIN Production.ProductSubcategory psc 
     ON p.ProductSubcategoryID = psc.ProductSubcategoryID
WHERE p.ListPrice = (
    SELECT MAX(p2.ListPrice)
    FROM Production.Product p2
    WHERE p2.ProductSubcategoryID = p.ProductSubcategoryID
);


/*---------------------------------------------------------------
 Question 5 (Author: David)
 Compare bicycle subcategories revenue between 2011 and 2012, 
 showing revenue by year and percentage growth.
----------------------------------------------------------------*/
SELECT psc.Name AS Subcategory,
       YEAR(soh.OrderDate) AS OrderYear,
       SUM(sod.LineTotal) AS Revenue
FROM Sales.SalesOrderDetail sod
JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
JOIN Production.Product p ON sod.ProductID = p.ProductID
JOIN Production.ProductSubcategory psc 
     ON p.ProductSubcategoryID = psc.ProductSubcategoryID
JOIN Production.ProductCategory pc 
     ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE pc.Name = 'Bikes' AND YEAR(soh.OrderDate) IN (2011, 2012)
GROUP BY psc.Name, YEAR(soh.OrderDate)
ORDER BY psc.Name, OrderYear;


/*---------------------------------------------------------------
 Question 6 (Author: Abiodun Oloruntimilehin)
 Determine the top territory by total sales amount.
----------------------------------------------------------------*/
SELECT TOP 1 st.Name AS Territory, SUM(soh.SubTotal) AS TotalSales
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
GROUP BY st.Name
ORDER BY TotalSales DESC;


/*---------------------------------------------------------------
 Question 7 (Author: AdventureWorks Example)
 What is the data type of the ListPrice column in Production.Product?
----------------------------------------------------------------*/
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Product'
  AND COLUMN_NAME = 'ListPrice';


/*---------------------------------------------------------------
 Question 8 (Author: Abiodun Oloruntimilehin)
 How many tables exist in the Sales schema?
----------------------------------------------------------------*/
SELECT COUNT(*) AS TableCount
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'Sales';
