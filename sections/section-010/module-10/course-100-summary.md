# Summary

Linux knows every user by a number, the user ID. `whoami` prints your name, and `id` prints your user ID, your primary group and every group you belong to. Each user gets a primary group of the same name on Ubuntu, and new files get that group.

The accounts live in three text files. `/etc/passwd` has one line per account with seven fields split by colons: name, `x`, user ID, group ID, comment, home folder and login shell. `/etc/shadow` holds the password hashes, and only `root` may read it. `/etc/group` lists the groups and their extra members.

`root` has user ID 0, and the kernel skips the permission checks for it. You work as a normal user and borrow the rights of `root` with `sudo`, one command at a time, or with `sudo -i` for a short `root` shell. On Ubuntu, members of the group `sudo` may use `sudo`; on Fedora and RHEL, the group is `wheel`.

- `sudo useradd -m -s /bin/bash <name>`: create a user with a home folder and `bash`.
- `sudo passwd <name>`: set the password; `sudo passwd -S <name>` shows `P` when it is set.
- `sudo usermod -aG sudo <name>`: allow `sudo`; always keep the `-a`.
- `sudo gpasswd -d <name> sudo`, `sudo userdel -r <name>`: undo.

<!-- astrona:playground:destroy -->
