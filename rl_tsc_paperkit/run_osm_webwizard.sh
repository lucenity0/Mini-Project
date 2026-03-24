#!/usr/bin/env zsh
set -euo pipefail

RAW_SUMO_HOME="${SUMO_HOME:-$HOME/sumo/share/sumo}"
if [[ -f "$RAW_SUMO_HOME/tools/osmWebWizard.py" ]]; then
  SUMO_SHARE="$RAW_SUMO_HOME"
elif [[ -f "$RAW_SUMO_HOME/share/sumo/tools/osmWebWizard.py" ]]; then
  SUMO_SHARE="$RAW_SUMO_HOME/share/sumo"
elif [[ -f "$HOME/sumo/share/sumo/tools/osmWebWizard.py" ]]; then
  SUMO_SHARE="$HOME/sumo/share/sumo"
else
  SUMO_SHARE="$RAW_SUMO_HOME"
fi

WIZARD="$SUMO_SHARE/tools/osmWebWizard.py"

if [[ ! -f "$WIZARD" ]]; then
  echo "osmWebWizard.py not found at: $WIZARD"
  echo "Set SUMO_HOME to your SUMO share path, e.g.:"
  echo "  export SUMO_HOME=\"$HOME/sumo/share/sumo\""
  exit 1
fi

export SUMO_HOME="$SUMO_SHARE"
export PYTHONPATH="$SUMO_HOME/tools:${PYTHONPATH:-}"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_PY="$SCRIPT_DIR/../.venv/bin/python"
if [[ -x "$VENV_PY" ]]; then
  PYTHON_BIN="$VENV_PY"
else
  PYTHON_BIN="python3"
fi

CERT_PATH="$($PYTHON_BIN -c 'import certifi; print(certifi.where())' 2>/dev/null || true)"
if [[ -n "$CERT_PATH" && -f "$CERT_PATH" ]]; then
  export SSL_CERT_FILE="$CERT_PATH"
fi

echo "Starting OSM WebWizard backend..."
echo "SUMO_HOME=$SUMO_HOME"
echo "PYTHON_BIN=$PYTHON_BIN"
echo "If browser does not open automatically, open: http://127.0.0.1:8010"

$PYTHON_BIN "$WIZARD" --remote --address 127.0.0.1 --port 8010
