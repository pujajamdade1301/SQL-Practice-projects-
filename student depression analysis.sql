
--SQL+ Tabluea Project[Student Depression Data Analysis]

select * from [dbo].[Depression+Student+Dataset]

--getting total gender specific count 
select Gender,count(*) Total from [dbo].[Depression+Student+Dataset] Group by Gender

--updating column name
update [dbo].[Depression+Student+Dataset]
set Gender = 'F' where Gender = 'Female'

update [dbo].[Depression+Student+Dataset]
set Gender = 'M' where Gender = 'Male'

-- checking null  values in gender column 
select * from [dbo].[Depression+Student+Dataset]
where Gender is null 

--checking extra spaces in gender column 
select * from [dbo].[Depression+Student+Dataset]
where Gender = '' 
 
--getting a count by age and it sorting with descending order. 
-- use of group by and order by 
select age,count(*) Total from [dbo].[Depression+Student+Dataset]
group by age 
order by age desc 

-- placing student in specific age group after creating a new column 
-- use of alter table 
alter table [dbo].[Depression+Student+Dataset]
add Age_Group varchar(max)

--giving value specifications to new column/updating 
--use of update,set,case.
update [dbo].[Depression+Student+Dataset]
set Age_Group =
case when age between 18 and 24 then 'A1'
else case when age between 25 and 30 then 'A2'
else 'A3' end end 

--count by age group 
select Age_Group,count (*) from [dbo].[Depression+Student+Dataset]
group by Age_Group

-- working with other colums as well 
select Academic_Pressure,count (*) from [dbo].[Depression+Student+Dataset]
group by Academic_Pressure

select Study_Satisfaction,count (*) from [dbo].[Depression+Student+Dataset]
group by Study_Satisfaction

select Sleep_Duration,count (*) from [dbo].[Depression+Student+Dataset]
group by Sleep_Duration

select Dietary_Habits,count (*) from [dbo].[Depression+Student+Dataset]
group by Dietary_Habits

select Have_you_ever_had_suicidal_thoughts,count (*) from [dbo].[Depression+Student+Dataset]
group by Have_you_ever_had_suicidal_thoughts

select Study_Hours,count (*) from [dbo].[Depression+Student+Dataset]
group by Study_Hours

select Financial_Stress,count (*) from [dbo].[Depression+Student+Dataset]
group by Financial_Stress

select Family_History_of_Mental_Illness,count (*) from [dbo].[Depression+Student+Dataset]
group by Family_History_of_Mental_Illness

select Depression,count (*) from [dbo].[Depression+Student+Dataset]
group by Depression

--Adding index column 
alter table [dbo].[Depression+Student+Dataset]
add Index_Column int identity (1,1)

alter table [dbo].[Depression+Student+Dataset]
alter column [Depression] varchar(max) 

update [dbo].[Depression+Student+Dataset]
set Depression =  'No'  where Depression = 0

update [dbo].[Depression+Student+Dataset]
set Depression = 'Yes' where Depression = '1'

select * from [dbo].[Depression+Student+Dataset]

select Depression,count(*) Total from [dbo].[Depression+Student+Dataset] 
group by Depression 