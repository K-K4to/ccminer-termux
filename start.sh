#!/data/data/com.termux/files/usr/bin/sh
# Runs ccminer and restarts it automatically if it exits or crashes.
cd "$(dirname "$0")"
trap 'echo "Stopped."; exit 0' INT TERM
while true; do
  ./ccminer -c config.json
  rc=$?
  echo "[$(date '+%F %T')] ccminer exited (code $rc). Restarting in 10 seconds... (Ctrl+C to stop)"
  sleep 10
done
