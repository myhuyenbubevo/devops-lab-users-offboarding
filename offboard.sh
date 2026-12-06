#!/usr/bin/env bash
# offboard.sh - removes a leaver's access without destroying their work.
# Usage: sudo ./offboard.sh USER          for example: sudo ./offboard.sh maya
#
# Each numbered block below is one item of the checklist in Part 4. Block 1 is done for you as the example.
# After each block, run  sudo ./offboard.sh maya  and then  sudo ./verify.sh  to see which checks turned green.
set -euo pipefail   # stop at the first error, instead of carrying on with half an offboarding

if [ $# -ne 1 ]; then                  # $# is the number of arguments; we want exactly one
  echo "usage: sudo $0 USER" >&2
  exit 1
fi
U="$1"              # the person who leaves
SUCCESSOR=priya     # the person who takes over their files

# 1. Example (done for you): lock the password (-L), expire the account (-e 1 = a date in 1970)
#    and give it a shell that refuses to log in.
usermod -L -e 1 -s /usr/sbin/nologin "$U"

# 2. TODO: kill every process the user owns. Tip: pkill -KILL -u "$U"
#    pkill fails when there is nothing to kill; add  || true  so set -e does not stop the script there.
pkill -KILL -u "$U" || true

# 3. TODO: remove the user's cron jobs. Tip: crontab -u "$U" -r   (also needs || true if there are none)
crontab -u "$U" -r || true

# 4. TODO: archive the home directory to /var/backups/$U-home.tar.gz, so the knowledge survives.
#    Tip: tar czf /var/backups/$U-home.tar.gz -C /home "$U"
tar czf "/var/backups/$U-home.tar.gz" -C /home "$U"

# 5. TODO: empty the SSH authorized_keys file, so the laptop key no longer opens the door.
#    Tip: ": > FILE" empties a file without deleting it.
: > "/home/$U/.ssh/authorized_keys"
# 6. TODO: remove the user from the groups sudo, devs and ops. Tip: gpasswd -d "$U" GROUP  (one line per group)
gpasswd -d "$U" sudo || true
gpasswd -d "$U" devs || true
gpasswd -d "$U" ops || true
# 7. TODO: give every file the user owns under /srv/clippy to "$SUCCESSOR".
#    Tip: find /srv/clippy -user "$U" -exec chown "$SUCCESSOR" {} +
find /srv/clippy -user "$U" -exec chown "$SUCCESSOR" {} +
# 8. TODO: the accounts nobody remembered (controls A4 and A5): the extra UID 0 account and sam-contractor.
#    Decide for each: delete or lock? Write down why in your submission.
sed -i '/^toor:/d' /etc/passwd /etc/shadow
usermod -L -e 1 -s /usr/sbin/nologin sam-contractor

echo "Offboarding of $U done. Now run: sudo ./verify.sh"
