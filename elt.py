import sys
from pathlib import Path

import psycopg

SKIP = ("\\", "BEGIN", "COMMIT")

def sql_file(name):
    lines = Path(name).read_text().splitlines()
    return "\n".join(x for x in lines if not x.startswith(SKIP))

def load_day(conn, day):
    path = Path("data") / f"orders_{day}.csv"
    with conn.cursor() as cur:
        with cur.copy("COPY stg_orders FROM STDIN (FORMAT csv, HEADER)") as copy:
            copy.write(path.read_bytes())
        staged = cur.rowcount
        cur.execute(sql_file("loads/incremental.sql"))
        cur.execute("SELECT COUNT(*) FROM clean_orders WHERE updated_at::date = %s", (day,))
        changed = cur.fetchone()[0]
        print(f"{day} staged {staged} rows, {changed} orders new or updated that day")

def main(days):
    with psycopg.connect() as conn:
        for day in days:
            with conn.transaction():
                load_day(conn, day)
        print("done")

if __name__ == "__main__":
    main(sys.argv[1:])