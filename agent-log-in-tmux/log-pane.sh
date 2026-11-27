#!/bin/sh
# Shows the newest agent log lines from QuotaSense, refreshed every 30 s. Needs jq and curl.
# Reads the local QuotaSense API on this machine; it writes nothing and sends nothing anywhere else.
url="${QUOTASENSE_URL:-http://127.0.0.1:8765}/snapshot.json"
while :; do
  clear
  echo "QuotaSense agent log (times in UTC)"
  curl -fsS "$url" 2>/dev/null |
    jq -r '[.events[]? | select(.kind | startswith("agent:"))][:8][]
           | "\(.ts[11:16])  \(.kind[6:])  \(.text)"' 2>/dev/null ||
    echo "QuotaSense does not answer at $url. Check that QuotaSense is running."
  sleep 30
done
