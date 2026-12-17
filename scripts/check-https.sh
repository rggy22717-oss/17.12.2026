#!/usr/bin/env sh
set -eu
DOMAIN="${1:-localhost}"
PORT="${2:-443}"
echo "== HTTPS response headers: ${DOMAIN}:${PORT} =="
curl --fail --silent --show-error --head "https://${DOMAIN}:${PORT}/" || { echo "HTTPS request failed. Check DNS, firewall, containers and certificate issuance." >&2; exit 1; }
echo
echo "== Certificate details =="
echo | openssl s_client -connect "${DOMAIN}:${PORT}" -servername "${DOMAIN}" 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName
echo
echo "== HTTP redirect =="
curl --silent --show-error --output /dev/null --write-out 'HTTP status: %{http_code}\nRedirect: %{redirect_url}\n' "http://${DOMAIN}/"