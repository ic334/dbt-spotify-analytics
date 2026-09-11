#!/usr/bin/env bash
# Regenerates the published site in docs/ : the dashboard data + the dbt lineage (DAG).
# Run from the repo root, after your models are built, then commit and push.
#
#   ./publish_docs.sh
#
set -euo pipefail
export DBT_PROFILES_DIR="$PWD"

echo "==> Building models so the marts are fresh..."
dbt build            # runs seed + run + test in dependency order

echo "==> Generating dbt docs (the DAG)..."
dbt docs generate

echo "==> Copying the DAG into docs/dag/ ..."
mkdir -p docs/dag
cp target/index.html target/manifest.json target/catalog.json docs/dag/

echo "==> Refreshing dashboard data from the marts..."
python3 docs/build_dashboard_data.py "$PWD/spotify.duckdb"

echo ""
echo "Done. Commit and push, then your site is live at:"
echo "  Dashboard : https://ic334.github.io/dbt-spotify-analytics/"
echo "  DAG       : https://ic334.github.io/dbt-spotify-analytics/dag/"
