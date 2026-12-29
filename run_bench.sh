#!/usr/bin/env bash
# ===========================================================================
#  run_bench.sh — launch the RAMZI Bench simulator (macOS, Linux, WSL)
#
#    ./run_bench.sh                open the simulator in your browser
#    ./run_bench.sh --port 9000    serve on a specific port
#    ./run_bench.sh --no-open      serve only; print the URL and wait
#    ./run_bench.sh --file         skip the server, open the file directly
#
#  Needs Python 3 for the local server (standard library only). Without it,
#  the page is opened directly as a file. Ctrl-C shuts the server down.
# ===========================================================================
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PAGE="index.html"
PORT=""
OPEN=1
USE_SERVER=1

while [ $# -gt 0 ]; do
  case "$1" in
    --port) PORT="${2:?--port needs a number}"; shift 2 ;;
    --no-open) OPEN=0; shift ;;
    --file) USE_SERVER=0; shift ;;
    -h|--help) sed -n '3,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $1  (try --help)" >&2; exit 2 ;;
  esac
done

if [ -n "$PORT" ]; then
  case "$PORT" in *[!0-9]*) echo "error: --port needs a number, got '$PORT'" >&2; exit 2 ;; esac
  if [ "${#PORT}" -gt 5 ] || [ "$((10#$PORT))" -lt 1 ] || [ "$((10#$PORT))" -gt 65535 ]; then
    echo "error: --port must be between 1 and 65535" >&2; exit 2
  fi
  PORT="$((10#$PORT))"
fi

[ -f "$DIR/$PAGE" ] || { echo "error: $PAGE not found in $DIR" >&2; exit 1; }

# --- pick a browser opener for this platform ------------------------------
# A failed opener must not stop the server, so fall back to a message.
open_url() {
  if [ "$(uname -s)" = Darwin ]; then open "$1" && return 0
  elif command -v wslview  >/dev/null 2>&1; then wslview "$1" >/dev/null 2>&1 && return 0
  elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$1" >/dev/null 2>&1 && return 0
  fi
  echo "  (open this yourself: $1)"
}

# --- no-server mode --------------------------------------------------------
if [ "$USE_SERVER" -eq 1 ] && ! python3 -c 'import sys; sys.exit(sys.version_info < (3, 7))' >/dev/null 2>&1; then
  echo "Python 3.7+ not found — opening the file directly."
  USE_SERVER=0
fi
if [ "$USE_SERVER" -eq 0 ]; then
  echo "RAMZI Bench  →  $DIR/$PAGE"
  if [ "$OPEN" -eq 1 ]; then open_url "file://$DIR/$PAGE"; fi
  exit 0
fi

# --- find a free port ------------------------------------------------------
port_in_use() {
  python3 -c 'import socket, sys
s = socket.socket(); s.settimeout(0.5)
sys.exit(s.connect_ex(("127.0.0.1", int(sys.argv[1]))) != 0)' "$1"
}
if [ -n "$PORT" ]; then
  if port_in_use "$PORT"; then echo "error: port $PORT is already in use" >&2; exit 1; fi
else
  for p in $(seq 8731 8760); do
    if ! port_in_use "$p"; then PORT="$p"; break; fi
  done
  [ -n "$PORT" ] || { echo "error: no free port in 8731-8760" >&2; exit 1; }
fi

URL="http://127.0.0.1:$PORT/$PAGE"

# --- serve, and always clean up on the way out -----------------------------
python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$DIR" \
  >/dev/null 2>&1 &
SRV=$!
# EXIT is the one trap that always fires: a script backgrounded from a
# non-interactive shell inherits SIGINT as ignored, and bash cannot trap a
# signal that was ignored on entry, so an INT-only trap could leak the server.
cleanup() {
  kill "$SRV" 2>/dev/null || true
  wait "$SRV" 2>/dev/null || true
  echo; echo "server stopped."
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# wait for it to actually accept connections before opening the browser
READY=0
for _ in $(seq 1 50); do
  kill -0 "$SRV" 2>/dev/null || break
  if port_in_use "$PORT"; then READY=1; break; fi
  sleep 0.1
done
[ "$READY" -eq 1 ] || { echo "error: the server did not start on port $PORT" >&2; exit 1; }

echo "RAMZI Bench  →  $URL"
echo "  guide:  RAMZI_Bench_Guide.md"
echo "  Ctrl-C to stop."
if [ "$OPEN" -eq 1 ]; then open_url "$URL"; fi

wait "$SRV"
