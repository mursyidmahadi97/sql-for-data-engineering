import csv
import random
import sys
from datetime import date, datetime, timedelta
from pathlib import Path

PRICES = {"P01": 49.0, "P02": 19.5, "P03": 189.0, "P04": 59.9}
START = date(2026, 10, 1)

def new_orders(day):
    rng = random.Random(day.toordinal())
    first_id = 100000 + (day - START).days * 1000
    start = datetime(day.year, day.month, day.day)
    rows = []
    for i in range(rng.randint(80, 120)):
        pid = rng.choice(list(PRICES))
        ts = start + timedelta(seconds=rng.randrange(86400))
        rows.append({"order_id": first_id + i, "customer_id": rng.randint(1, 200),
                     "product_id": pid, "quantity": rng.randint(1,5),
                     "unit_price": PRICES[pid], "status": "placed",
                     "ordered_at": ts, "updated_at": ts})
    return rows

def export(day):
    rows = new_orders(day)
    rng = random.Random(-day.toordinal())
    if day > START:
        for row in rng.sample(new_orders(day - timedelta(days=1)), 30):
            row["status"] = "shipped"
            row["updated_at"]= datetime(day.year, day.month, day.day, 9)
            rows.append(row)
    rows += rng.sample(rows, 3)
    rng.choice(rows)["quantity"] = ""
    rng.choice(rows)["quantity"] = "two"
    return rows

if __name__ == "__main__":
    day = date.fromisoformat(sys.argv[1])
    rows = export(day)
    out = Path("data") / f"orders_{day}.csv"
    out.parent.mkdir(exist_ok=True)
    with out.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(f"wrote {len(rows)} rows to {out}")