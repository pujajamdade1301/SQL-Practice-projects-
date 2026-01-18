create database Project1
use Project1

select * from [dbo].[Urban_MentalWellbeing]

---Rounded values

UPDATE [dbo].[Urban_MentalWellbeing]
SET Sleep_Hours = ROUND(Sleep_Hours, 1);

UPDATE [dbo].[Urban_MentalWellbeing]
SET Commute_Hours = ROUND(Commute_Hours, 1);


SELECT COUNT(*) AS TotalRows
FROM [dbo].[Urban_MentalWellbeing];

----check null values 


SELECT *
FROM [dbo].[Urban_MentalWellbeing]
WHERE Age IS NULL 
   OR Stress_Level IS NULL
   OR Happiness_Level IS NULL
   OR Sleep_Hours IS NULL
   OR Commute_Hours IS NULL;


---no null values found 
-- statistical analysis-getting average min max values in each column for further reporting 

SELECT
    AVG(Age) AS Avg_Age,
    MIN(Age) AS Min_Age,
    MAX(Age) AS Max_Age,
    
    AVG(Commute_Hours) AS Avg_Commute,
    MIN(Commute_Hours) AS Min_Commute,
    MAX(Commute_Hours) AS Max_Commute,
    
    AVG(Stress_Level) AS Avg_Stress,
    MIN(Stress_Level) AS Min_Stress,
    MAX(Stress_Level) AS Max_Stress,
    
    AVG(Happiness_Level) AS Avg_Happiness,
    MIN(Happiness_Level) AS Min_Happiness,
    MAX(Happiness_Level) AS Max_Happiness,
    
    AVG(Sleep_Hours) AS Avg_Sleep,
    MIN(Sleep_Hours) AS Min_Sleep,
    MAX(Sleep_Hours) AS Max_Sleep
FROM [dbo].[Urban_MentalWellbeing];

--checking categorical values 

SELECT DISTINCT Occupation FROM [dbo].[Urban_MentalWellbeing];

---importing data to power bi 





