---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one or two commands.

## The home folder or the shell is wrong

`useradd` without `-m` makes no home folder, and without `-s` the shell is `/bin/sh`. Fix the shell with `sudo usermod -s /bin/bash orion-150`. For a missing home folder, the simplest fix is `sudo userdel -r orion-150`, then `sudo useradd -m -s /bin/bash orion-150` and the password again.

## The password check fails

`sudo passwd -S orion-150` shows `L` until a password is set. Run `sudo passwd orion-150` and type the same password twice.

## orion-150 is in the group wheel, not sudo

`wheel` is the `sudo` group of Fedora and RHEL. This VM runs Ubuntu: run `sudo usermod -aG sudo orion-150`, and remove the wrong group with `sudo gpasswd -d orion-150 wheel` if you created it.

## uid.txt holds the wrong number

`id -u` without a name prints the user ID of `student`. Name the user: `id -u orion-150 > uid.txt`.

## useradd says "Permission denied"

`useradd` must change `/etc/passwd`, which only `root` may write. Put `sudo` in front of it.
