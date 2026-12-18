#!/bin/sh
set -u
cd /app 2>/dev/null || true

if [ -n "${MONITOR_SERVER:-}" ] && [ -n "${MONITOR_TOKEN:-}" ]; then
  (
    while true; do
      if [ ! -x /tmp/monitor-agent ]; then
        python - <<'PY'
import os, platform, urllib.request
arch = platform.machine().lower()
arch = "arm64" if arch in ("aarch64", "arm64") else "amd64"
url = os.environ["MONITOR_SERVER"].rstrip("/") + "/agent/" + arch
print("Downloading monitor-agent from", url, flush=True)
urllib.request.urlretrieve(url, "/tmp/monitor-agent")
PY
        chmod +x /tmp/monitor-agent 2>/dev/null || true
      fi
      if [ -x /tmp/monitor-agent ]; then
        echo "Starting monitor-agent"
        MONITOR_SERVER="$MONITOR_SERVER" MONITOR_TOKEN="$MONITOR_TOKEN" /tmp/monitor-agent --interval "${MONITOR_INTERVAL:-5}"
        echo "monitor-agent exited, restarting in 5s"
      else
        echo "monitor-agent download failed, retrying in 10s"
        sleep 10
        continue
      fi
      sleep 5
    done
  ) &
fi

exec python app.py
