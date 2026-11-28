"""Run a named SQL report against the bundled SQLite demo data."""

import argparse
import csv
import sqlite3
import sys
from contextlib import closing
from pathlib import Path

ROOT = Path(__file__).resolve().parent
REPORTS = {path.stem: path for path in sorted((ROOT / "reports").glob("*.sql"))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", choices=REPORTS)
    args = parser.parse_args()

    with closing(sqlite3.connect(":memory:")) as database:
        for filename in ("schema.sql", "seed.sql"):
            database.executescript((ROOT / filename).read_text(encoding="utf-8"))

        rows = database.execute(REPORTS[args.report].read_text(encoding="utf-8"))
        writer = csv.writer(sys.stdout)
        writer.writerow([column[0] for column in rows.description])
        writer.writerows(rows)


if __name__ == "__main__":
    main()
