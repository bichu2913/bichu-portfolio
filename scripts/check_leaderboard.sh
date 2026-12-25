#!/usr/bin/env bash
# Reads the Bichu Drift leaderboard. Fails if it is offline.
# The address and publishable key come from js/game/leaderboard.js.
set -euo pipefail
src="$(dirname "$0")/../js/game/leaderboard.js"
url=$(grep -oE "https://[a-z0-9]+\.supabase\.co/rest/v1/rpc" "$src")
key=$(grep -oE "sb_publishable_[A-Za-z0-9_-]+" "$src")
curl --fail --silent --show-error --max-time 30 --retry 3 --retry-all-errors --output /dev/null \
    -X POST "$url/top_drift_scores" \
    -H "apikey: $key" -H "Content-Type: application/json" -d '{"p_limit":1}'
echo "Leaderboard is online."
