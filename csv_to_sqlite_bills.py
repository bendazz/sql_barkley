import pandas as pd
import sqlite3

df = pd.read_csv('bills.csv')
df = df.convert_dtypes()
conn = sqlite3.connect('bills.db')
df.to_sql('bills', conn, if_exists='replace', index=False)
conn.close()
print('Database bills.db created with table bills.')
