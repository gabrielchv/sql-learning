#!/usr/bin/env bash
# Applies the exercises in order against the compose MySQL container.
set -euo pipefail

CONTAINER="${CONTAINER:-sql-learning}"

for file in 01.sql 02.sql 03.sql 04.sql; do
  printf '==> %s\n' "$file"
  docker exec -i "$CONTAINER" mysql -uroot -proot <"$file" >/dev/null
done

echo "done: tutorialdb schema is at 04.sql"
