import pandas as pd

df = pd.read_excel('raw_cnc_data.xlsx')

df = df.drop_duplicates()

df['Shift'] = df['Shift'].str.strip().str.title()
df['Operator'] = df['Operator'].str.strip().str.title()
df['Machine_ID'] = (
    df['Machine_ID']
    .str.strip()
    .str.upper()
    .str.replace('-', '', regex=False)
)
df['Machine_ID'] = (
    df['Machine_ID'].str[0] + '-' + df['Machine_ID'].str[1:]
)

df['Downtime_Mins'] = df['Downtime_Mins'].fillna(0)
df['Downtime_Reason'] = df['Downtime_Reason'].fillna('No Downtime').str.strip()

df['Good_Units'] = df['Actual_Units'] - df['Rejected_Units']
df['Efficiency_Pct'] = round((df['Actual_Units'] / df['Target_Units']) * 100, 2)
df['Defect_Rate_Pct'] = round((df['Rejected_Units'] / df['Actual_Units']) * 100, 2)

df.to_csv('clean_cnc_data.csv', index=False)
df.to_excel('clean_cnc_report.xlsx', index=False)
print('Success! Clean CSV and Excel files created.')
