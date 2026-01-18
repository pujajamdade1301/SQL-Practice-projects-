select * from New_table

-----------------------------------------------------------------------------
create database PROD 

use PROD

select * from [dbo].[Prod+Env+Inventory+Dataset]

select * from [dbo].[Products+(1)]

select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Prod+Env+Inventory+Dataset]

---checking for null values 
 select distinct [Order_Date_DD_MM_YYYY] 
 from [dbo].[Prod+Env+Inventory+Dataset]
 where [Order_Date_DD_MM_YYYY] is null or  [Order_Date_DD_MM_YYYY] = ' ' 

 select distinct [Product_ID]
 from [dbo].[Prod+Env+Inventory+Dataset]
 where [Product_ID] is null or [Product_ID] = ' '

 --fixing IDs using update  and set 

 update [dbo].[Prod+Env+Inventory+Dataset]
 set [Product_ID]= 7 where [Product_ID] =21


 update [dbo].[Prod+Env+Inventory+Dataset]
 set [Product_ID]= 11 where [Product_ID] =22

 select distinct [Product_ID]
 from [dbo].[Prod+Env+Inventory+Dataset] order by [Product_ID]

 select distinct [Availability] from [dbo].[Prod+Env+Inventory+Dataset]


 select distinct [Demand] from [dbo].[Prod+Env+Inventory+Dataset] 

 --creating new table using left join 

 select * into New_table from 
 (select a.[Order_Date_DD_MM_YYYY],
 a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price]

 from [dbo].[Prod+Env+Inventory+Dataset] as a 
 left join [dbo].[Products+(1)] as b on a.[Product_ID]=b.[Product_ID]) x 

 --check new table 

 select * from New_table 

--- we can import this new table for reporting purpose to power bi desktop
