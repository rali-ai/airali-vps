#!/bin/sh
set -eu

CERT_DIR=/etc/letsencrypt/live/airali.me
WEB_CERT_DIR=/home/web/certs

test -r "$CERT_DIR/fullchain.pem"
test -r "$CERT_DIR/privkey.pem"
install -m 644 "$CERT_DIR/fullchain.pem" "$WEB_CERT_DIR/airali.me.fullchain.pem"
install -m 600 "$CERT_DIR/privkey.pem" "$WEB_CERT_DIR/airali.me.privkey.pem"
docker exec nginx nginx -t
docker exec nginx nginx -s reload
