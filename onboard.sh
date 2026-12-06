#!/usr/bin/env bash
# onboard.sh - creates tomas with exactly the access he needs, and removes the "everybody is root" rule.
# Usage: sudo ./onboard.sh
#
# Each numbered block below is one item of the checklist in Part 5. Block 1 is done for you as the example.
set -euo pipefail

# 1. Example (done for you): the account, only if it does not exist yet (so the script can run twice).
#    -m makes the home directory, -s the shell, -G the extra group.
id tomas >/dev/null 2>&1 || useradd -m -s /bin/bash -G devs tomas

# 2. TODO: set a temporary password, then force a change at the first login.
#    Tips: echo 'tomas:SomeTemporaryPassword' | chpasswd     and     chage -d 0 tomas
 echo 'tomas:SomeTemporaryPassword'| chpasswd 
chage -d 0 tomas
# 3. TODO: write the sudo rule for exactly ONE command into a temporary file, for example /tmp/tomas.sudoers.
#    The line has the form:   USER ALL=(root) NOPASSWD: /full/path/of/command and its arguments
#    The full path of systemctl is /usr/bin/systemctl. The command is: systemctl restart clippy
echo 'tomas ALL=(root) NOPASSWD: /usr/bin/systemctl restart clippy' > /tmp/tomas.sudoers
# 4. TODO: validate the file BEFORE installing it, then install it with mode 0440:
#    visudo -cf /tmp/tomas.sudoers
#    install -m 440 /tmp/tomas.sudoers /etc/sudoers.d/tomas
visudo -cf /tmp/tomas.sudoers
install -m 440 /tmp/tomas.sudoers /etc/sudoers.d/tomas
rm -f /tmp/tomas.sudoers
# 5. TODO: remove the old rule that gives the whole group devs passwordless root: the file /etc/sudoers.d/devs
rm -f /etc/sudoers.d/devs

echo "Onboarding done. Check with: sudo -l -U tomas"
