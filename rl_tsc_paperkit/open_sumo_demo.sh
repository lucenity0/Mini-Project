#!/usr/bin/env zsh
set -euo pipefail

CFG_DEFAULT="$HOME/sumo/share/sumo/tools/game/cross.sumocfg"
CFG="${1:-$CFG_DEFAULT}"
APP_CANDIDATES=(
  "/Applications/SUMO sumo-gui.app"
  "$HOME/Applications/SUMO sumo-gui.app"
)
LOG="$HOME/Library/Logs/sumo_gui_launch.log"
SUMO_GUI_BIN_CANDIDATES=(
  "/Applications/SUMO sumo-gui.app/Contents/MacOS/SUMO sumo-gui"
  "$HOME/Applications/SUMO sumo-gui.app/Contents/MacOS/SUMO sumo-gui"
  "$HOME/sumo/bin/sumo-gui"
)
SUMO_SHARE="$HOME/sumo/share/sumo"
CFG_DIR="$(cd "$(dirname "$CFG")" && pwd)"
CFG_BASE="$(basename "$CFG" .sumocfg)"
VIEW_FILE="$CFG_DIR/$CFG_BASE.view.xml"

APP=""
for candidate in "${APP_CANDIDATES[@]}"; do
  if [[ -d "$candidate" ]]; then
    APP="$candidate"
    break
  fi
done

SUMO_GUI_BIN=""
for candidate in "${SUMO_GUI_BIN_CANDIDATES[@]}"; do
  if [[ -x "$candidate" ]]; then
    SUMO_GUI_BIN="$candidate"
    break
  fi
done

mkdir -p "$(dirname "$LOG")"
: > "$LOG"

if [[ -z "$SUMO_GUI_BIN" ]]; then
  echo "SUMO GUI binary not found."
  echo "Checked:"
  printf '  %s\n' "${SUMO_GUI_BIN_CANDIDATES[@]}"
  exit 1
fi

if [[ -d "$SUMO_SHARE" ]]; then
  export SUMO_HOME="$SUMO_SHARE"
fi

if [[ ! -f "$CFG" ]]; then
  echo "SUMO config not found: $CFG"
  echo "Try: find \"$HOME\" -name \"*.sumocfg\" 2>/dev/null | head"
  exit 1
fi

echo "Launching SUMO GUI..."
echo "Config: $CFG"

# Stop stale instance so args are applied.
pkill -f "SUMO sumo-gui|sumo-gui" >/dev/null 2>&1 || true
sleep 1

# Ensure XQuartz is running for X11-backed SUMO rendering.
pkill -f "Xquartz|X11.bin|xinit|quartz-wm" >/dev/null 2>&1 || true
sleep 1
open -a XQuartz >/dev/null 2>&1 || true
sleep 3

# Persist the setting that usually prevents GLX context crashes.
defaults write org.xquartz.X11 enable_iglx -bool true >/dev/null 2>&1 || true
sleep 1

DISPLAY_VALUE="$(launchctl getenv DISPLAY)"
if [[ -z "$DISPLAY_VALUE" ]]; then
  DISPLAY_VALUE="${DISPLAY:-:0}"
fi
if [[ "$OSTYPE" == darwin* ]] && [[ "$DISPLAY_VALUE" == /private/tmp/* || "$DISPLAY_VALUE" == /tmp/* ]]; then
  DISPLAY_VALUE=":0.0"
fi

LAUNCH_PREFIX=()
if [[ "$OSTYPE" == darwin* ]]; then
  LAUNCH_PREFIX=("env" "DISPLAY=$DISPLAY_VALUE" "LIBGL_ALWAYS_INDIRECT=1" "LIBGL_ALWAYS_SOFTWARE=1")
else
  LAUNCH_PREFIX=("env" "DISPLAY=$DISPLAY_VALUE")
fi

echo "[display] $DISPLAY_VALUE"

GUI_FLAGS=("-c" "$CFG" "--window-size" "1400,900" "--window-pos" "40,40")
if [[ -f "$VIEW_FILE" ]]; then
  GUI_FLAGS+=("-g" "$VIEW_FILE")
fi
GUI_FLAGS+=("-d" "200")
if [[ "${SUMO_PLAIN:-0}" == "1" ]]; then
  GUI_FLAGS=("-T" "${GUI_FLAGS[@]}")
fi

echo "[mode-1] direct sumo-gui binary"
echo "Command: ${LAUNCH_PREFIX[*]} $SUMO_GUI_BIN ${GUI_FLAGS[*]}" >> "$LOG"
"${LAUNCH_PREFIX[@]}" "$SUMO_GUI_BIN" "${GUI_FLAGS[@]}" >> "$LOG" 2>&1 &
SUMO_PID=$!
sleep 4

if kill -0 "$SUMO_PID" >/dev/null 2>&1; then
  osascript -e 'tell application "SUMO sumo-gui" to activate' >/dev/null 2>&1 || true
  echo "SUMO GUI is running (PID: $SUMO_PID)."
  exit 0
fi

echo "Direct launch exited quickly. Trying app bundle fallback..."

if [[ -d "$APP" ]]; then
  echo "[mode-2] app bundle with args"
  open -na "$APP" --args -c "$CFG" --window-size 1400,900 --window-pos 40,40 -d 200 >/dev/null 2>&1 || true
  sleep 3

  # Try bringing window to front.
  osascript -e 'tell application "SUMO sumo-gui" to activate' >/dev/null 2>&1 || true

  if pgrep -f "SUMO sumo-gui|sumo-gui" >/dev/null 2>&1; then
    echo "SUMO GUI appears to be running."
    exit 0
  fi

  # Fallback: direct app launcher without args.
  echo "[mode-3] app bundle without args"
  open -a "$APP" >/dev/null 2>&1 || true
  sleep 2
  osascript -e 'tell application "SUMO sumo-gui" to activate' >/dev/null 2>&1 || true

  if pgrep -f "SUMO sumo-gui|sumo-gui" >/dev/null 2>&1; then
    echo "SUMO GUI started without args. Load config manually from File > Open Simulation."
    echo "Use this file: $CFG"
    exit 0
  fi
fi

echo "SUMO GUI still not visible."
echo "Diagnostics written to: $LOG"
echo "Last 20 log lines:"
tail -n 20 "$LOG" || true
echo "Try launching manually once from Finder:"
echo "  $APP"
exit 1
