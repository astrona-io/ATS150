#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-150-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/shared-150-010-03-01
quiet_login_message
# The learner manages groups and ownership with sudo in this lab. The image
# may not give student sudo rights, so the lab does, without a password prompt.
root_file /etc/sudoers.d/90-student-150 0440 <<'FILE'
student ALL=(ALL) NOPASSWD:ALL
FILE
sudo visudo -cqf /etc/sudoers.d/90-student-150
# vega-150 is the second crew member who shares the folder.
getent passwd vega-150 >/dev/null || sudo useradd -m -s /bin/bash vega-150
sudo rm -rf /srv/crew-150
if getent group crew-150 >/dev/null; then
  sudo groupdel crew-150
fi
as_student touch "$student_home/.bashrc"
as_student sed -i "/^umask /d" "$student_home/.bashrc"
new_workspace "$workspace"
student_file "$workspace/share-request.txt" <<'FILE'
Group: crew-150 (members: student, vega-150)
Shared folder: /srv/crew-150 (owner root, group crew-150)
New files in the folder belong to crew-150 and the group can change them. Nobody else can read them.
FILE
