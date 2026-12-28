#!/bin/bash
# Run once as root on the server. Touches only: the one_neck app folder, /var/lib/one-neck,
# /usr/local/bin/one-neck-update and /etc/cron.d/one-neck.
set -euo pipefail
cd "$(dirname "$0")"
APP=/srv/shiny-server/sample-apps/one_neck
[ "$(id -u)" = 0 ] || { echo "Please run as root."; exit 1; }
for c in git flock timeout runuser; do command -v $c >/dev/null || { echo "Missing: $c. Nothing was changed."; exit 1; }; done
id shiny >/dev/null 2>&1 || { echo "User shiny not found. Nothing was changed."; exit 1; }
[ -d /srv/shiny-server/sample-apps ] || { echo "App folder not found. Nothing was changed."; exit 1; }
[ -d /etc/cron.d ] || { echo "cron not found. Nothing was changed."; exit 1; }
install -d -o shiny -g shiny -m 755 "$APP" /var/lib/one-neck
chown shiny:shiny "$APP"
install -o root -g root -m 755 one-neck-update /usr/local/bin/one-neck-update
runuser -u shiny -- /usr/local/bin/one-neck-update
echo '*/5 * * * * shiny /usr/local/bin/one-neck-update >> /var/lib/one-neck/update.log 2>&1' > /etc/cron.d/one-neck
chmod 644 /etc/cron.d/one-neck
cmp /var/lib/one-neck/repo/index.html "$APP/index.html" && echo "Done. The server now checks GitHub every 5 minutes."
