#!/bin/sh
set -eu

# Run as root on the selected OCI host. Keep Docker's live chains out of the
# persistent rules file; only add the two web ports before the existing reject.
RULES=/etc/iptables/rules.v4
LINE='-A INPUT -p tcp -m multiport --dports 80,443 -j ACCEPT'

if ! grep -Fxq -- "$LINE" "$RULES"; then
    cp -a "$RULES" "$RULES.pre-airali-site"
    awk -v line="$LINE" '/^-A INPUT -j REJECT/ { print line } { print }' "$RULES" > "$RULES.airali-new"
    iptables-restore --test < "$RULES.airali-new"
    mv "$RULES.airali-new" "$RULES"
fi

if ! iptables -C INPUT -p tcp -m multiport --dports 80,443 -j ACCEPT 2>/dev/null; then
    iptables -I INPUT 5 -p tcp -m multiport --dports 80,443 -j ACCEPT
fi
