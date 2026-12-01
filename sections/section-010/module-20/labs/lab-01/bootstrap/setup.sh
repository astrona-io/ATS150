#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-150-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/perms-150-010-02-01
quiet_login_message
new_workspace "$workspace"
student_file "$workspace/launch.sh" 0644 <<'FILE'
#!/bin/bash
echo "Launch checks passed"
FILE
student_file "$workspace/secrets.env" 0644 <<'FILE'
RELAY_TOKEN=4c1d9e7a
FILE
student_file "$workspace/keys/beacon.key" 0644 <<'FILE'
beacon-key-150
FILE
as_student chmod 0755 "$workspace/keys"
