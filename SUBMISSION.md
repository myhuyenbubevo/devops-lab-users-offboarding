# Submission

Fork URL: https://github.com/myhuyenbubevo/devops-lab-users-offboarding

## Files to commit

- [x] `offboard.sh` and `onboard.sh`: your two scripts, committed to the repo

## Questions

Answer in your own words. Where a question asks for output, paste it in a code block.

### Q1. Why lock Maya's account instead of deleting it? Describe what you saw in the `ghost` experiment (the UID reuse) and why it is a security problem.

**Your answer:**

We lock Maya's account instead of deleting it so we have enough time to safely transfer all her data and files to the new user (Priya) without losing anything. In the `ghost` experiment, deleting `ghost` left `diary.txt` owned by his old UID (`1007`), and when `stranger` was created next, Linux reused UID `1007`—giving `stranger` full access to `ghost`'s private file.


### Q2. Maya had access in five different places (groups, SSH, cron, a running process, files). List all five and the command you used to find or fix each.

**Your answer:**

1. Groups (`sudo`, `devs`, `ops`):** `id maya`
2. SSH key (`authorized_keys`):** `sudo ls -la /home/maya/.ssh`
3. Cron job (`backup-sync.sh`):** `sudo crontab -l -u maya`
4. Running process (`backup-sync`):** `pgrep -u maya -a`
5. Files (`/srv/clippy/backups` and `/srv/clippy/releases/v3.txt`):** `sudo find / -xdev -user maya -not -path '/home/maya*' 2>/dev/null`


### Q3. Paste the output of `sudo ./verify.sh` after running your scripts. It must end with **ALL CHECKS PASSED**.

**Your answer:**

buvo@LAPTOP-HJM98DG3:~/devops-lab-users-offboarding$ sudo ./verify.sh
== Maya has left: her access is gone ==
PASS  Maya's account still exists (locked, not deleted)
PASS  Maya cannot log in (locked, expired or nologin)
PASS  Maya is not in sudo
PASS  Maya is not in devs or ops
PASS  Maya's SSH key no longer works (authorized_keys gone or empty)
PASS  Maya has no cron jobs
PASS  No process runs as Maya
PASS  Nothing under /srv/clippy is owned by Maya
PASS  ...her files went to priya (the successor)
PASS  Her knowledge is saved: /var/backups/maya-home.tar.gz exists
== The accounts nobody remembered ==
PASS  Only root has UID 0 (no 'toor')
PASS  No account has an empty password
PASS  sam-contractor cannot log in
== Sudo done right ==
PASS  sudoers is valid (visudo -c)
PASS  no group (%name) has passwordless ALL anymore
== Tomas, the new hire ==
PASS  tomas exists with a home directory and bash
PASS  tomas is in devs
PASS  tomas must change his password at first login
PASS  tomas can restart clippy with sudo
PASS  ...and nothing else (no ALL)
== Nobody else was harmed ==
PASS  priya is still in devs and ops
PASS  priya can still log in

ALL CHECKS PASSED (22/22)

### Q4. **Tear down.** Paste the output of `sudo ./verify-teardown.sh`. It must end with **TEARDOWN VERIFIED**.

**Your answer:**

buvo@LAPTOP-HJM98DG3:~/devops-lab-users-offboarding$ sudo ./verify-teardown.sh
PASS  user maya is gone
PASS  user priya is gone
PASS  user tomas is gone
PASS  user sam-contractor is gone
PASS  user ghost is gone
PASS  user stranger is gone
PASS  only root has UID 0 (toor is gone)
PASS  group devs is gone
PASS  group ops is gone
PASS  /srv/clippy is gone
PASS  /etc/sudoers.d has no lab rules
PASS  the offboarding archive is gone
PASS  no process runs the lab background job
PASS  no leftover home directories

TEARDOWN VERIFIED (14/14)
