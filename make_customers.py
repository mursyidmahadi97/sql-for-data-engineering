import csv
import random
import sys
from datetime import date, timedelta
from pathlib import Path

CITIES = ["Lahore", "Austin", "Berlin", "Nairobi", "Lima"]
START = date(2026, 10, 1)

def snapshot(day):
    city = {c: random.Random(c).choice(CITIES) for c in range(1, 201)}
    d = START
    while d < day:
        d += timedelta(days=1)
        rng = random.Random(d.toordinal() * 7)
        for c in rng.sample(range(1, 201), 3):
            city[c] = rng.choice([x for x in CITIES if x != city[c]])
    return [{"customer_id": c, "name": f"Customer {c}", "city": city[c]} for c in city]

if __name__ == "__main__":
    day = date.fromisoformat(sys.argv[1])
    rows = snapshot(day)
    out = Path("data") / f"customers_{day}.csv"
    out.parent.mkdir(exist_ok=True)
    with out.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(f"wrote {len(rows)} customers to {out}")