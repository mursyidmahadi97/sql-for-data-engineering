import sys
from datetime import date, timedelta
from pathlib import Path

import psycopg

from make_customers import snapshot
from make_orders import export

STEPS = ["customers", "orders", "sales"]

def stage(cur, table, rows):
    with cur.copy(f"COPY {table} FROM STDIN") as copy:
        for row in rows:
            copy.write_row(list(row.values()))

def run_day(conn, day):
    with conn.transaction(), conn.cursor() as cur:
        cur.execute("SELECT set_config('etl.day', %s, true)", (str(day),))
        stage(cur, "staging.customers", snapshot(day))
        stage(cur, "staging.orders", export(day))
        for step in STEPS:
            cur.execute(Path(f"warehouse/sql/{step}.sql").read_text())
        cur.execute(Path("warehouse/sql/checks.sql").read_text())
        failed = [name for name, failures in cur.fetchall() if failures > 0]
        if failed:
            raise RuntimeError(f"{day}: checks failed: {', '.join(failed)}")
        print(f"{day}: loaded, all checks passed")

def main(first, last):
    day = date.fromisoformat(first)
    last = date.fromisoformat(last)
    with psycopg.connect(dbname="warehouse") as conn:
        while day <= last:
            run_day(conn, day)
            day += timedelta(days=1)

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[-1])