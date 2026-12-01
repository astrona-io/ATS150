#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-150-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/users-150-010-01-01
student_bash "sudo useradd -m -s /bin/bash orion-150"
student_bash "echo 'orion-150:Relay-150-pass' | sudo chpasswd"
student_bash "sudo usermod -aG sudo orion-150"
student_bash "id -u orion-150 > '$workspace/uid.txt'"
