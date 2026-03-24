#!/usr/bin/env zsh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LATEST_CFG="$(find "$SCRIPT_DIR" -maxdepth 2 -type f -name "osm.sumocfg" | sort | tail -n 1)"

if [[ -z "$LATEST_CFG" ]]; then
  echo "No generated osm.sumocfg found under: $SCRIPT_DIR"
  echo "Generate one first via ./run_osm_webwizard.sh"
  exit 1
fi

echo "Opening scenario: $LATEST_CFG"
SUMO_PLAIN=1 "$SCRIPT_DIR/run_sumo_gui.sh" "$LATEST_CFG"
