#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
BACKEND="$ROOT/backend"
FRONTEND="$ROOT/frontend"

kill_port() {
  local port="$1"
  local pids
  pids="$(lsof -tiTCP:"$port" -sTCP:LISTEN 2>/dev/null || true)"
  if [ -n "$pids" ]; then
    kill -9 $pids 2>/dev/null || true
  fi
}

kill_port 8000
kill_port 5173

cd "$BACKEND"
source .venv/bin/activate
python app.py > "$ROOT/backend.log" 2>&1 &
BACKEND_PID=$!

cd "$FRONTEND"
npm run dev -- --host 127.0.0.1 > "$ROOT/frontend.log" 2>&1 &
FRONTEND_PID=$!

trap 'kill $BACKEND_PID $FRONTEND_PID 2>/dev/null || true' EXIT
wait
