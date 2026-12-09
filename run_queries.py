"""Runs every query in queries.sql and writes the output to results.md."""
import sqlite3, re

con = sqlite3.connect("store.db")
sql = open("queries.sql").read()
blocks = re.split(r"(?m)^-- (Q\d+: .*)$", sql)
out = ["# Query results\n"]
for title, body in zip(blocks[1::2], blocks[2::2]):
    cur = con.execute(body.strip().rstrip(";"))
    cols = [c[0] for c in cur.description]
    rows = cur.fetchmany(12)
    out.append(f"## {title}\n")
    out.append("| " + " | ".join(cols) + " |")
    out.append("|" + "---|" * len(cols))
    for r in rows:
        out.append("| " + " | ".join(str(v) for v in r) + " |")
    out.append("")
open("results.md", "w").write("\n".join(out))
print("results.md written")
