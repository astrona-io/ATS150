# Users, Groups And Permissions

A Linux system is shared. Many people and many programs use the same files at the same time, and the system must decide who can read, change or run each one. Users, groups and permissions are how Linux makes that decision. Every file on the disk and every running program carries an owner, a group and a set of permission bits.

The section starts with users. You learn how Linux stores each account and its numeric user ID, why the account `root` can do everything, and how `sudo` lets a normal user run a single command as `root`. You create a new user, give it a password and allow it to use `sudo`.

Next, you learn to read and change permissions. The ten characters at the start of `ls -l`, such as `-rwxr-xr-x`, say what the owner, the group and everybody else may do with a file or a folder. You change them with `chmod`, in letters and in numbers such as `755` and `600`.

Last, you change who owns a file with `chown` and `chgrp`, and you decide which permissions new files get with `umask`. Together with groups and the setgid bit on a folder, these let a team share one folder safely.

## What you will learn

When you finish this section, you will be able to:

- Read the user ID, the groups and the account lines of a user, and explain what makes `root` special.
- Run a command as `root` with `sudo`, and create, change and remove a user that may use `sudo`.
- Read the permission string of a file or a folder, and change it with `chmod` in letters and in numbers.
- Change the owner and the group of a file with `chown` and `chgrp`, and create a group with members.
- Set the default permissions of new files with `umask`, and share a folder with a group through the setgid bit.
