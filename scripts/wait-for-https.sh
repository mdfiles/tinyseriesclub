#!/usr/bin/env bash
# Wait for GitHub to issue the custom-domain certificate, then enforce HTTPS.
set -u
DOMAIN=tinyseriesclub.markdownfiles.ai
REPO=mdfiles/tinyseriesclub
LOG=/tmp/tinyseriesclub-https.log

log() { echo "$(date +%H:%M:%S) $*" | tee -a "$LOG"; }

log "watching for certificate on $DOMAIN"
for i in $(seq 1 180); do
  sub=$(echo | timeout 8 openssl s_client -servername "$DOMAIN" -connect "$DOMAIN:443" 2>/dev/null \
        | openssl x509 -noout -subject 2>/dev/null)
  if [ -n "${sub:-}" ] && case "$sub" in *"$DOMAIN"*) true;; *) false;; esac; then
    log "certificate issued: $sub"
    sleep 20
    for p in / /privacy.html /terms.html; do
      log "GET https://$DOMAIN$p -> $(curl -s -o /dev/null -w '%{http_code}' "https://$DOMAIN$p")"
    done
    if gh api -X PUT "repos/$REPO/pages" -F https_enforced=true >/dev/null 2>&1; then
      log "https_enforced=true set"
    else
      log "ERROR: failed to set https_enforced"
    fi
    log "pages state: $(gh api "repos/$REPO/pages" --jq '{status,cname,https_enforced}' 2>&1)"
    exit 0
  fi
  [ $((i % 10)) -eq 0 ] && log "still waiting (${i}m)"
  sleep 60
done
log "TIMEOUT: certificate not issued after 180 minutes"
exit 1
