

create database test_env

use test_env

select * from [dbo].[Products]

select * from [dbo].[Test+Environment+Inventory+Dataset]

-----------------------------------------------------------------------------------------------

select a.[Order_Date_DD_MM_YYYY],
a.product_id,a.[Availability],a.demand,b.product_name,b.unit_price

 from [dbo].[Test+Environment+Inventory+Dataset] as a
left join Products as b on a.Product_ID = b.Product_ID

------------------------------------------------------------------------------------------------

select * into New_table from (select a.[Order_Date_DD_MM_YYYY],
a.product_id,a.[Availability],a.demand,b.product_name,b.unit_price

 from [dbo].[Test+Environment+Inventory+Dataset] as a
left join Products as b on a.Product_ID = b.Product_ID) x


select * from New_table

------------------------------------------------------------------------------------------------

create database PROD

USE PROD

SELECT * FROM [dbo].[Prod+Env+Inventory+Dataset]

select distinct [Order_Date_DD_MM_YYYY] 
from [dbo].[Prod+Env+Inventory+Dataset]
where Order_Date_DD_MM_YYYY is null or Order_Date_DD_MM_YYYY = ''

select distinct Product_ID
from [dbo].[Prod+Env+Inventory+Dataset] order by Product_ID

update [dbo].[Prod+Env+Inventory+Dataset]
set Product_ID = 7 where Product_ID = 21

update [dbo].[Prod+Env+Inventory+Dataset]
set Product_ID = 11 where Product_ID = 22

select distinct Availability from [Prod+Env+Inventory+Dataset] where Availability is null or Availability = ''

select distinct Demand from [Prod+Env+Inventory+Dataset] where Demand is null or Demand = ''

SELECT * FROM [dbo].[Products]

select * into New_table from (select a.[Order_Date_DD_MM_YYYY],
a.product_id,a.[Availability],a.demand,b.product_name,b.unit_price

 from [dbo].[Prod+Env+Inventory+Dataset] as a
left join Products as b on a.Product_ID = b.Product_ID) x


