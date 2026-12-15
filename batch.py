from pytrends.request import TrendReq
import psycopg2
import requests
import time
# from newspaper import Article

CATEGORY_FILTERS = {

    "linux": [
        "linux",
        "ubuntu",
        "debian",
        "redhat",
        "centos",
        "rocky",
        "alma",
        "kernel",
        "カーネル",
        "mint",
        "脆弱性",
        "cve"
    ],

    "情報漏えい": [
        "情報漏洩",
        "情報漏えい",
        "漏洩",
        "脆弱性",
        "cve",
        "ランサムウェア",
        "マルウェア",
        "不正アクセス",
        "ゼロデイ",
        "インシデント",
        "攻撃",
        "vpn",
        "認証",
        "パスワード",
        ],

    "ai": [
        "ai",
        "chatgpt",
        "copilot",
        "claude",
        "gemini",
        "llm",
        "openai",
        "生成ai",
        "openai",
        "rag",
        "agent",
        "prompt"
        ]

    }

conn = psycopg2.connect(
    dbname="pj_rails_7_restore",
    user="rails_user",
    password="dirac700226",
    host="127.0.0.1",
    port=54377
)

cur = conn.cursor()
pytrends = TrendReq(hl='ja', tz=540)

def get_suggestions(keyword):
    url = "http://suggestqueries.google.com/complete/search"
    params = {"client": "firefox", "q": keyword}
    return requests.get(url, params=params).json()[1]

def save_keyword(name):
    cur.execute("""
        INSERT INTO tech_keywords (name, created_at, updated_at)
        VALUES (%s, NOW(), NOW())
        ON CONFLICT (name) DO NOTHING
        RETURNING id
    """, (name,))
    r = cur.fetchone()
    if r:
        return r[0]

    cur.execute("SELECT id FROM tech_keywords WHERE name=%s", (name,))
    return cur.fetchone()[0]

def save_trend(keyword_id, date, score):
    cur.execute("""
        INSERT INTO tech_trends
        (
            keyword_id,
            date,
            score,
            created_at,
            updated_at
        )
        VALUES
        (
            %s,
            %s,
            %s,
            NOW(),
            NOW()
        )
        ON CONFLICT (keyword_id, date)
        DO UPDATE
        SET
            score = EXCLUDED.score,
            updated_at = NOW()
    """, (keyword_id, date, score))


def save_relation(
    parent_id,
    child_id,
    rank
):
    cur.execute("""
        INSERT INTO tech_keyword_relations
        (
            parent_keyword_id,
            child_keyword_id,
            rank,
            discovered_at,
            created_at,
            updated_at
        )
        VALUES
        (
            %s,
            %s,
            %s,
            NOW(),
            NOW(),
            NOW()
        )
        ON CONFLICT DO NOTHING
    """,
    (
        parent_id,
        child_id,
        rank
    ))

# ✅ UIから取得
cur.execute("SELECT name FROM tech_candidates WHERE selected = true")
seed_keywords = [row[0] for row in cur.fetchall()]

for seed in seed_keywords:

    parent_id = save_keyword(seed)

    related = get_suggestions(seed)

    for rank, kw in enumerate(
        related[:10],
        start=1
    ):

        filters = CATEGORY_FILTERS.get(
            seed.lower()
        )

        if filters:

            if not any(
                word.lower() in kw.lower()
                for word in filters
            ):
                print("Skip Category:", kw)
                continue

        print("Processing:", kw)

        time.sleep(10)

        child_id = save_keyword(kw)

        save_relation(
            parent_id,
            child_id,
            rank
        )

        keyword_id = child_id

        try:
            pytrends.build_payload([kw], timeframe='today 12-m')
            df = pytrends.interest_over_time()
        except Exception:
            print("Rate limited")
            continue

        if df.empty or df[kw].max() <= 20:
            print("Skip:", kw)
            continue

        for date, row in df.iterrows():
            save_trend(keyword_id, date, int(row[kw]))

conn.commit()
cur.close()
conn.close()

print("DONE")