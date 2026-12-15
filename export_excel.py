# export_excel.py

import pandas as pd
import psycopg2

conn = psycopg2.connect(
    host="localhost",
    port="54377",
    database="pj_rails_7_restore",
    user="rails_user",
    password="dirac700226"
)

sql = """
SELECT
    k.name as keyword,
    t.score,
    t.date
FROM tech_trends t
JOIN tech_keywords k
ON k.id = t.keyword_id
ORDER BY t.date DESC;
"""

df = pd.read_sql(sql, conn)

df.to_excel(
    "trend_export.xlsx",
    index=False
)

print("DONE")