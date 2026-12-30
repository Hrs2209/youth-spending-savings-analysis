--QUERY 1 : DATA TYPE AND DIAGNOSIS

SELECT
   Income,
   typeof(Income),
   Total_Expenses,
   typeof(Total_Expenses),
   Disposable_Income,
   typeof(Disposable_Income)
FROM youth
LIMIT 5;

 

--QUERY 2 : CHECK TABLE STRUCTURE 

PRAGMA table_info(youth);



--QUERY 3 : FINANCIAL DATA TYPE CHECK 

SELECT
  typeof(Income)AS Income_Type,
  typeof(Loan_Repayment)AS Loan_Type,
  typeof(Total_Expenses)AS Expense_Type,
  typeof(Disposable_Income)AS Disposable_Type,
  typeof(Total_Potential_Savings)AS Savings_Type
FROM youth
LIMIT 5;



--QUERY 4 : CREATE CLEAN WORKING TABLE

DROP TABLE IF EXISTS youth_clean; 

CREATE TABLE youth_clean AS
SELECT *,
CAST(REPLACE(Income, ',', '') AS REAL) AS Income_Num,
CAST(REPLACE(Total_Expenses, ',', '') AS REAL) AS Total_Expenses_Num,
CAST(REPLACE(Disposable_Income, ',', '') AS REAL) AS Disposable_Income_Num,
CAST(REPLACE(Total_Potential_Savings, ',', '') AS REAL) AS Total_Potential_Savings_Num
FROM youth;
ALTER TABLE youth_clean
RENAME COLUMN "Overspending." TO Overspending;
ALTER TABLE youth_clean
RENAME COLUMN "Income_Band." TO Income_Band; 




--QUERY 5 : YOUTH FINANCIAL OVERVIEW 

SELECT
   count(*) AS Total_People, 
   round(AVG(Income_Num),2) AS Average_Income,
   round(AVG(Total_Expenses_Num),2) AS Average_Expenses,
   round(AVG(Disposable_Income_Num),2) AS Average_Money_Left,
   round(AVG(Total_Potential_Savings_Num),2) AS Average_Potential_Savings
   FROM youth_clean; 
   
   
   
--QUERY 6 : CITY TIER COMPARISON

SELECT
   City_Tier,
   count(*) AS Total_People,
   round(AVG(Income_Num),2) AS Average_Income,
   round(avg(Total_Expenses_Num),2) AS Average_Expenses,
   round(avg(Disposable_Income_Num),2) AS Average_Money_Left,
   round(AVG(Disposable_Income_Num)*100.0/AVG(Income_Num),2) 
   AS Income_Retained_Percentage
FROM youth_clean
GROUP BY City_Tier
ORDER BY City_Tier;



--QUERY 7 : LOAN IMPACT ANALYSIS 

SELECT 
   Has_Loan, 
   count(*) AS Total_People,
   round(avg(Income_Num),2) AS Average_Income,
   round(avg(Total_Expenses_Num),2) AS Average_Expenses,
   round(avg(Disposable_Income_Num),2) AS Average_Money_Left,
   round(avg(Disposable_Income_Num) * 100.0/ avg(Income_Num),2)
   as Income_Retained_Percentage 
FROM youth_clean 
GROUP BY Has_Loan
ORDER BY Has_Loan;
   
   
   
--QUERY 8 : OVERSPENDING INVESTIGATION 

SELECT
   Overspending,
   count(*) AS Total_People,
   round(avg(Income_Num),2) AS Average_Income,
   round(avg(Total_Expenses_Num),2) AS Average_Expenses,
   round(avg(Disposable_Income_Num),2) AS Average_Money_Left
FROM youth_clean
GROUP BY Overspending
ORDER BY Overspending;



--QUERY 9 : INCOME BAND & SAVINGS OPPURTUNITY ANALYSIS 

SELECT 
   Income_Band,
   count(*) AS Total_People,
   round(avg(Income_Num),2) AS Average_Income,
   round(avg(Disposable_Income_Num),2) AS Average_Money_Left,
   round(avg(Total_Potential_Savings_Num),2) AS Average_Potential_Savings, 
   round(avg(Disposable_Income_Num)*100.0/ avg(Income_Num),2) AS Income_Retained_Percentage
FROM youth_clean
GROUP BY Income_Band
ORDER BY 
 CASE Income_Band
 WHEN 'Under 20k' THEN 1
 WHEN '20k-40k' THEN 2
 WHEN '40k-60k' THEN 3 
 WHEN '60k-1L' THEN 4
 WHEN 'Above 1L' THEN 5
 ELSE 6
 END;
   
   
   