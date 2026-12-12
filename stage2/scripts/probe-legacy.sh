#!/usr/bin/env bash
case "${1:-}" in
  docs|api) site=$1 ;;
  *) printf 'Usage: %s docs|api\n' "$0" >&2; exit 2 ;;
esac

while :; do
  for ip in 10.42.1.11 10.42.1.12 10.42.1.13; do
    code=$(curl -s -o /dev/null --max-time 2 -w '%{http_code}' \
      -H "Host: $site.lab" "http://$ip/")
    printf '%s %s %s\n' "$(date -u '+%F %T')" "$ip" "${code:-000}"
  done
  sleep 1
done >> "$HOME/lab/probe-$site.log"
