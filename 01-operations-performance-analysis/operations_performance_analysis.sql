-- Exercise 1 - Top 10 records - Data exploration
SELECT *
FROM Operations_Cleaned_Data
LIMIT 10;

-- Exercise 2 - Total cases - Data exploration
SELECT Count(*)AS Total_cases
FROM Operations_Cleaned_Data;

-- Exercise 3 - Count cases by department - Department and case analysis
SELECT Department, 
       Count (*) AS Total_cases
FROM Operations_Cleaned_Data
GROUP BY Department
ORDER BY Total_cases DESC;

-- Exercise 4 - Average processing time by department - Department and case analysis
SELECT 
     Department,
	 ROUND(AVG(Processing_Time_Min),2) AS Avg_Processing_Time_Min
FROM Operations_Cleaned_Data
WHERE Processing_Time_Min IS NOT NULL
GROUP BY Department
ORDER BY Avg_Processing_Time_Min ASC;

-- Exercise 5 - Case status distribution - Department and case analysis
SELECT Status,
       COUNT (*) AS Total_Cases
FROM Operations_Cleaned_Data
GROUP BY Status
ORDER BY Total_Cases DESC;

-- Exercise 6 - Monthly case volume - Monthly trends
SELECT 
     strftime('%Y-%m',Created_date) AS Month,
	 COUNT(*) AS Total_cases
FROM Operations_Cleaned_Data
GROUP BY Month
ORDER By Month;

-- Exercise 7 - Identify the busiest departments - Performance identification
SELECT 
     Department, 
	 COUNT (*) AS Total_cases
FROM Operations_Cleaned_Data
GROUP BY Department
ORDER BY Total_cases DESC
LIMIT 3;

-- Exercise 8: Identify departments with the longest processing times - Performance identification
SELECT
    Department,
    ROUND(AVG(CAST(Processing_Time_Min AS REAL)), 2)
        AS Avg_Processing_Time_Min
FROM Operations_Cleaned_Data
WHERE Processing_Time_Min IS NOT NULL
GROUP BY Department
ORDER BY Avg_Processing_Time_Min DESC;

-- Exercise 9: Analyse completed cases - Completed case analysis
SELECT
    Department,
    ROUND(AVG(CAST(Processing_Time_Min AS REAL)), 2) AS Avg_Time_Min,
    ROUND(
        MAX(CAST(Processing_Time_Min AS REAL))
        - MIN(CAST(Processing_Time_Min AS REAL)), 2
    ) AS Processing_Time_Range_Min
FROM Operations_Cleaned_Data
WHERE Status = 'Completed'
  AND Processing_Time_Min IS NOT NULL
GROUP BY Department
ORDER BY Processing_Time_Range_Min DESC;

-- Exercise 10 - Actual processing time vs department targets - Actual vs target comparison
SELECT
    o.Department,
    COUNT(*) AS Total_Cases,
    ROUND(AVG(o.Processing_Time_Min), 2) AS Actual_Avg_Processing_Min,
    t.Target_Avg_Processing_Min
FROM Operations_Cleaned_Data AS o
JOIN Department_Targets AS t
    ON o.Department = t.Department
GROUP BY
    o.Department,
    t.Target_Avg_Processing_Min
ORDER BY Actual_Avg_Processing_Min DESC;

-- Exercise 11 - Monthly Case Volume vs Department Targets - Monthly workload vs target
SELECT
    strftime('%Y-%m', o.Created_Date) AS Month,
    o.Department,
    COUNT(*) AS Actual_Cases,
    t.Monthly_Target_Cases,
    COUNT(*) - t.Monthly_Target_Cases AS Difference,
    CASE
        WHEN COUNT(*) >= t.Monthly_Target_Cases
        THEN 'Meeting Target'
        ELSE 'Below Target'
    END AS Workload_Status
FROM Operations_Cleaned_Data AS o
JOIN Department_Targets AS t
    ON o.Department = t.Department
GROUP BY
    Month,
    o.Department,
    t.Monthly_Target_Cases
ORDER BY
    Month,
    o.Department;