
create database SQLProject1 

--Creating table 

create Table Transactions(
Transaction_id INT PRIMARY KEY,
Transaction_date Date,
Category varchar(20),
Sub_Category varchar(30),
Amount INT,
Payment_mode varchar(20),
);

 select * from Transactions

 --Inserting Values in Table 
 INSERT INTO Transactions VALUES

 (1, '2025-01-01', 'Food', 'Pizza', 450, 'UPI'),
(2, '2025-01-02', 'Food', 'Street Food', 120, 'Cash'),
(3, '2025-01-03', 'Food', 'Cafe', 300, 'UPI'),
(4, '2025-01-04', 'Food', 'Ice Cream', 180, 'Cash'),


(5, '2025-01-05', 'Clothes', 'Ethnic Wear', 2600, 'Card'),
(6, '2025-01-06', 'Clothes', 'Footwear', 3200, 'Card'),
(7, '2025-01-07', 'Clothes', 'Formal Shirt', 1400, 'UPI'),
(8, '2025-01-08', 'Clothes', 'Accessories', 650, 'Cash'),

(9, '2025-01-09', 'Grocery', 'Fruits', 350, 'UPI'),
(10, '2025-01-10', 'Grocery', 'Vegetables', 280, 'Cash'),
(11, '2025-01-11', 'Grocery', 'Grains', 900, 'UPI'),
(12, '2025-01-12', 'Grocery', 'Household Items', 540, 'Card'),

(13, '2025-01-13', 'Food', 'Pizza', 700, 'UPI'),
(14, '2025-01-14', 'Clothes', 'Ethnic Wear', 2100, 'Card'),
(15, '2025-01-15', 'Grocery', 'Fruits', 420, 'Cash');

--check table values 
select * from Transactions 

--Total Spending by category

select Category,
sum(Amount) total_spend from Transactions
Group by Category
order by total_spend Desc;

-- Average spend per Payment mode 

select Payment_mode,
round(AVG(Amount),2) avg_spend from Transactions
Group by Payment_mode 
order by  avg_spend desc

--How much is spent per day/daily spend trends 

select Transaction_date,
sum(Amount) Daily_spend from Transactions 
Group by Transaction_date 
order by Transaction_date;

--High Value Transactions / show Transactions Where amount > avg amount 

select * from Transactions 
where Amount > (select AVG(Amount) from Transactions);

-- Category wise Ranking(total spend) 

select Category, 
sum(amount) total_spend,
rank() over (order by sum(amount) desc) spend_rank
from Transactions
group by Category;

--Expense labeling using CASE
--Classify transactions by spend level

select Transaction_id,Category,Amount,
case 
when amount > 2000 then 'High Spend'
when amount BETWEEN 500 AND 2000 then 'Medium Spend'
else 'Low Spend'
end  spend_type
from Transactions;

--Which payment mode has the highest total spending overall??
 
select top 1  Payment_Mode,
sum(Amount) Highest_spend from Transactions
group by Payment_mode
order by Highest_spend desc;

--*--*--*--*---*--*--*--*--*--*--*--*--*--*--*--*