from pytrends.request import TrendReq
import psycopg2
import requests

conn = psycopg2.connect(
    dbname="tech_db",
    user="postgres",
    password="password",
    host="127.0.0.1",
    port=5432
)

cur = conn.cursor()

pytrends = TrendReq(hl='ja', tz=540)

def get_suggestions(keyword):
    url = "http://suggestqueries.google.com/complete/search"
    params = {"client": "firefox", "q": keyword}
    res = requests.get(url, params=params).json()
    return res[1]

def save_keyword(name):
    cur.execute(
        "INSERT INTO tech_keywords (name) VALUES (%s) ON CONFLICT (name) DO NOTHING RETURNING id",
        (name,)
    )
    result = cur.fetchone()
    if result:
        return result[0]

