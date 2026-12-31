-- 1. Machine Performance & Bottleneck Check
SELECT 
    Machine_ID,
    SUM(Good_Units) AS Total_Good_Units,
    ROUND(AVG(Efficiency_Pct), 2) AS Avg_Efficiency,
    ROUND(AVG(Defect_Rate_Pct), 2) AS Avg_Defect_Rate,
    SUM(Downtime_Mins) AS Total_Downtime_Mins
FROM clean_cnc_data
GROUP BY Machine_ID
ORDER BY Total_Downtime_Mins DESC;

-- 2. Top Downtime Causes
SELECT 
    Downtime_Reason,
    COUNT(*) AS Incident_Count,
    SUM(Downtime_Mins) AS Lost_Minutes
FROM clean_cnc_data
WHERE Downtime_Reason != 'No Downtime'
GROUP BY Downtime_Reason
ORDER BY Lost_Minutes DESC;

-- 3. Morning vs Night Shift Comparison
SELECT 
    Shift,
    SUM(Good_Units) AS Total_Good_Units,
    ROUND(AVG(Efficiency_Pct), 2) AS Avg_Efficiency,
    SUM(Downtime_Mins) AS Total_Downtime_Mins
FROM clean_cnc_data
GROUP BY Shift;
