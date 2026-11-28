import pandas as pd, numpy as np
rng = np.random.default_rng(42)

N, CUSTOMERS = 50000, 2000
normal = ["IN","GB","US","DE","AE","SG","FR"]
risky = ["IR","KP","SY","MM","AF"]

df = pd.DataFrame({
    "customer_id": rng.integers(1, CUSTOMERS+1, N),
    "txn_time": pd.Timestamp("2026-01-01")
        + pd.to_timedelta(rng.integers(0, 90*24*60, N), unit="m"),
    "amount": np.round(rng.lognormal(6.5, 1.0, N), 2),
    "country": rng.choice(normal, N, p=[.35,.2,.15,.1,.1,.05,.05]),
    "is_suspicious": 0,
})

# Type 1: large payments, many to high-risk countries
idx = rng.choice(N, 400, replace=False)
df.loc[idx, "amount"] = np.round(rng.uniform(8000, 30000, 400), 2)
df.loc[idx[:240], "country"] = rng.choice(risky, 240)
df.loc[idx, "is_suspicious"] = 1

# Type 2: structuring (many small payments inside 24 hours)
rows = []
for c in rng.choice(np.arange(1, CUSTOMERS+1), 40, replace=False):
    t0 = pd.Timestamp("2026-01-01") + pd.to_timedelta(int(rng.integers(0, 88*24)), unit="h")
    for _ in range(10):
        rows.append({"customer_id": c,
                     "txn_time": t0 + pd.to_timedelta(int(rng.integers(0, 24*60)), unit="m"),
                     "amount": round(float(rng.uniform(900, 1900)), 2),
                     "country": rng.choice(normal), "is_suspicious": 1})
df = pd.concat([df, pd.DataFrame(rows)], ignore_index=True)

df.insert(0, "txn_id", range(1, len(df)+1))
df.to_csv("transactions.csv", index=False)
print(len(df), "rows |", df.is_suspicious.sum(), "suspicious")
