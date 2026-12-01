#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-150-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/users-150-010-01-01
quiet_login_message
# The learner manages accounts with sudo in this lab. The image may not give
# student sudo rights, so the lab does, without a password prompt.
root_file /etc/sudoers.d/90-student-150 0440 <<'FILE'
student ALL=(ALL) NOPASSWD:ALL
FILE
sudo visudo -cqf /etc/sudoers.d/90-student-150
if getent passwd orion-150 >/dev/null; then
  sudo userdel -r orion-150 2>/dev/null || true
fi
new_workspace "$workspace"
student_file "$workspace/access-request.txt" <<'FILE'
New operator: orion-150
Login shell: /bin/bash
Home folder: /home/orion-150
Rights: may run commands as root with sudo
FILE
