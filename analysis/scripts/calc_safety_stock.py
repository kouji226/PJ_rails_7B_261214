# ファイル：scripts/calc_safety_stock.py
import pandas as pd
import numpy as np

# -------------------------
# Step1：読み込み
# -------------------------
df_demand = pd.read_csv("../data_raw/sap_demand_daily.csv")
df_supply = pd.read_csv("../data_raw/sap_supply.csv")

# -------------------------
# Step2：日次データ補完（重要）
# -------------------------
df_demand["日付"] = pd.to_datetime(df_demand["日付"])

all_days = pd.date_range(df_demand["日付"].min(), df_demand["日付"].max())

fixed = []

for item, data in df_demand.groupby("品目コード"):
    data = data.set_index("日付").reindex(all_days, fill_value=0)
    data["品目コード"] = item
    data = data.rename_axis("日付").reset_index()
    fixed.append(data)

df_demand = pd.concat(fixed)

# -------------------------
# Step3：需要統計
# -------------------------
records = []

for item, data in df_demand.groupby("品目コード"):
    demand = data["日次出庫量"]

    mu = demand.mean()
    sigma = demand.std(ddof=0)

    if np.isnan(sigma):
        sigma = 0

    records.append({
        "品目コード": item,
        "平均需要": mu,
        "需要標準偏差": sigma
    })

df_stats = pd.DataFrame(records)
df_stats.to_csv("../data_processed/demand_stats.csv", index=False)

# -------------------------
# Step4：リードタイム
# -------------------------
df_supply["発注日"] = pd.to_datetime(df_supply["発注日"])
df_supply["入荷日"] = pd.to_datetime(df_supply["入荷日"])

df_supply["LT"] = (df_supply["入荷日"] - df_supply["発注日"]).dt.days

lt_stats = df_supply.groupby("品目コード")["LT"].agg(["mean", "std"]).reset_index()
lt_stats.columns = ["品目コード", "LT平均", "LT標準偏差"]

lt_stats.to_csv("../data_processed/leadtime_stats.csv", index=False)

# -------------------------
# Step5：結合
# -------------------------
demand_stats = pd.read_csv("../data_processed/demand_stats.csv")
lt_stats = pd.read_csv("../data_processed/leadtime_stats.csv")

df = pd.merge(demand_stats, lt_stats, on="品目コード", how="left")

# 欠損補完
df["需要標準偏差"] = df["需要標準偏差"].fillna(0)
df["LT平均"] = df["LT平均"].fillna(1)
df["LT平均"] = df["LT平均"].clip(lower=1)

# -------------------------
# Step6：安全在庫
# -------------------------
Z = 2.05

df["安全在庫"] = Z * df["需要標準偏差"] * np.sqrt(df["LT平均"])

df.to_csv("../output/safety_stock.csv", index=False)
