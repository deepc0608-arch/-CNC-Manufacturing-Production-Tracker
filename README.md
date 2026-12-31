🏭 CNC Machining Production & Downtime Tracker

An end-to-end industrial data analytics and MIS reporting project built using Python (Pandas), MySQL, and Microsoft Excel.

📌 Project Overview

Manufacturing plants rely on daily shift logs to track output and equipment health, but manual logs often suffer from duplicate entries, inconsistent machine IDs, and missing downtime values. This project automates data cleaning, runs SQL bottleneck analysis, and delivers an interactive Excel MIS dashboard.

🛠️ Tools & Tech Stack

• Python (Pandas): Automated data deduplication, text standardization, missing value handling, and KPI calculation (Good_Units, Efficiency_Pct, Defect_Rate_Pct).
• MySQL: Structured querying (GROUP BY, AVG, SUM, ORDER BY) to isolate machine-level bottlenecks, top downtime root causes, and shift performance gaps.
• Microsoft Excel: Interactive Pivot Tables, PivotCharts, and Slicers (Machine_ID & Shift) for management reporting.

🔍 Key Business Insights

• Primary Bottleneck (C-03): Machine C-03 recorded the lowest average efficiency (79.63%), highest defect rate (11.72%), and 740 minutes of total downtime.
• Root Cause (Spindle Jam): Repeated spindle jams accounted for 71.5% (740 out of 1,035 minutes) of all lost production time.
• Shift Gap: Night shift efficiency dropped to 87.46% (vs. 93.13% on Morning shift) due to recurring night-shift machine breakdowns.

📂 Repository Files

• raw_cnc_data.xlsx — Raw multi-shift factory production logs
• clean_cnc.py — Python automation script for data cleaning & KPI generation
• clean_cnc_data.csv — Standardized dataset ready for database ingestion
• cnc_queries.sql — MySQL queries for operational bottleneck analysis
• clean_cnc_report.xlsx — Interactive Excel PivotTable & Slicer dashboard.
## 📊 Dashboard & SQL Output Preview
![Excel Dashboard](cnc_dashboard.png)
![MySQL Analysis](mysql_cnc_results.png)
