# Ownership And Umask

Permissions only make sense together with the owner and the group of a file. A team that shares files needs a group, a folder that belongs to that group and new files that the whole group can change. A private file needs the right owner and a mode that nobody else can read, from the moment it is created.

This module shows how to change the owner and the group of a file, how to create groups and add members, and how the umask decides the mode of every new file. It ends with a shared folder that keeps the group on every new file.

## What you will learn

After this module, you can:

- change the owner and the group of a file with `chown` and `chgrp`;
- create a group, add members and explain when a new membership takes effect;
- read the umask and work out the mode of new files and folders;
- change the umask for one shell and for every new shell;
- build a shared folder with the setgid bit, and recognise the sticky bit and the setuid bit.

## How the module is laid out

**Owners And Groups** covers `chown`, `chgrp`, `groupadd` and group membership. **Default Permissions With Umask** explains how new files get their mode. **Shared Folders With Setgid** puts it all together in a folder a team shares. A lab follows the last part, and a short summary and a knowledge check close the module.

## Before you start

You should know how to read a mode such as `-rw-r--r--`, how to change it with `chmod` in symbolic and numeric form, and how to run a command as `root` with `sudo`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`, who may use `sudo`. A second user, `vega-150`, exists, and `~/flight/route.txt` is a small file to practise on.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
