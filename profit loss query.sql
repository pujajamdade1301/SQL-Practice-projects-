create database test_env

use test_env

select * from [dbo].[Products]

select * from [dbo].[Test+Environment+Inventory+Dataset]

--checking values from each column 

select distinct product_id from [dbo].[Test+Environment+Inventory+Dataset]

select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Test+Environment+Inventory+Dataset]

select distinct [Availability] from [dbo].[Test+Environment+Inventory+Dataset]

select distinct  [Demand] from [dbo].[Test+Environment+Inventory+Dataset]

---------------------------------------------------------------------------------------------------

-- Combine tables but avoid duplicate Product_ID column
SELECT 
    A.[Order_Date_DD_MM_YYYY],  -- from Test+Environment+Inventory+Dataset
    A.[Product_ID],              -- keep only this Product_ID
    A.[Availability],
    A.[Demand],
    B.[Product_Name],            -- from Products table
    B.[Unit_Price]               -- from Products table
FROM [dbo].[Test+Environment+Inventory+Dataset] AS A
LEFT JOIN [dbo].[Products] AS B
    ON A.Product_ID = B.Product_ID;

--lets insert this data in new table 

SELECT 
    A.[Order_Date_DD_MM_YYYY],  
    A.[Product_ID],              
    A.[Availability],
    A.[Demand],
    B.[Product_Name],            
    B.[Unit_Price]               
INTO New_table                     
FROM [dbo].[Test+Environment+Inventory+Dataset] AS A
LEFT JOIN [dbo].[Products] AS B
    ON A.Product_ID = B.Product_ID;

select * from New_table


-- as we have our final table ready we will import this to power bi for reporting.

