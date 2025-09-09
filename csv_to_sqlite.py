import pandas as pd
import sqlite3

# Load the CSV file
df = pd.read_csv('eagles.csv')

# Infer column types and convert to best possible dtypes
df = df.convert_dtypes()

# Connect to SQLite database (will create if not exists)
conn = sqlite3.connect('eagles.db')

# Write the DataFrame to SQLite, inferring types
# Table name will be 'eagles'
df.to_sql('eagles', conn, if_exists='replace', index=False)

conn.close()
print('Database eagles.db created with table eagles.')
