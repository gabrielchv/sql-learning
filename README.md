# SQL-Learning

Four progressive MySQL exercises, one file each, all building on the same
`tutorialdb.people` table. The point of the sequence is to see the same table
evolve as each concept is introduced.

| File | Introduces |
| --- | --- |
| `01.sql` | Database/table creation, `INSERT` with explicit column lists, `SELECT` |
| `02.sql` | `AUTO_INCREMENT`, `UNIQUE`, `CHECK` constraints, composite `UNIQUE`, `TRUNCATE`, `ALTER TABLE` |
| `03.sql` | `DISTINCT`, `WHERE ... IN`, `LIKE`, aggregates (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`), `GROUP BY`, `ORDER BY`, `LIMIT` |
| `04.sql` | Foreign keys, one-to-many (`things.t_owner`), many-to-many (`ownership`), self-referencing pairs (`friendship`) |

The comments in each file are the reasoning, not decoration: `03.sql` explains
why every non-aggregated column in a `SELECT` has to appear in `GROUP BY`, and
`04.sql` explains why a many-to-many relation needs its own join table.

## Running

Needs Docker only. Start the server, then apply the files in order:

```bash
docker compose up -d --wait
./run.sh          # applies 01.sql through 04.sql
```

Or interactively, without a host port:

```bash
docker exec -it sql-learning mysql -u root -proot tutorialdb
```

The container deliberately does not publish 3306 — `run.sh` uses `docker exec`,
so nothing needs to be reachable from the host, and the stack does not collide
with a MySQL you already run locally. Add `ports: ["3307:3306"]` to the compose
file if you want to point a desktop client at it.

Each file begins with `DROP TABLE IF EXISTS people`, so they are meant to be run
in order and are safe to re-run — the later files discard the earlier state
rather than appending to it.

## Note on the sample data

`02.sql` uses fabricated CPF-shaped values purely to demonstrate a `CHAR(11)
UNIQUE` constraint. They are sequential placeholders, not real documents.
