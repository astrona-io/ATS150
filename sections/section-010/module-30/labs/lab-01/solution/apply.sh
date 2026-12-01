#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-150-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/shared-150-010-03-01
student_bash "sudo groupadd crew-150"
student_bash "sudo usermod -aG crew-150 student"
student_bash "sudo usermod -aG crew-150 vega-150"
student_bash "sudo mkdir /srv/crew-150"
student_bash "sudo chown root:crew-150 /srv/crew-150"
student_bash "sudo chmod 2770 /srv/crew-150"
student_bash "echo 'umask 0007' >> ~/.bashrc"
student_bash "umask 0007 && echo 'Fuel 1500' > /srv/crew-150/manifest.txt"
