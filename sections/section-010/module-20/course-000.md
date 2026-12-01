# File Permissions

A server holds files that everyone may read, such as the list of users, and files that must stay private, such as passwords and keys. It also holds programs that only some users should run. Linux decides all of this with a few permission bits on each file and folder.

This module shows how to read those bits in the output of `ls -l` and what they mean for a file and for a folder. Then it shows how to change them with `chmod`, both with letters such as `u+x` and with numbers such as `755` and `600`.

## What you will learn

After this module, you can:

- read the file type and the nine permission characters in `ls -l`;
- explain what read, write and execute mean for a file and for a folder;
- tell which of owner, group and others a permission applies to;
- change permissions with `chmod` in symbolic form, such as `u+x` and `go-rwx`;
- change permissions with `chmod` in numeric form, such as `755`, `644`, `600` and `700`.

## How the module is laid out

**Reading Permissions** explains the permission string and what each bit allows. **Changing Permissions With Chmod** shows the two ways to change it. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to list files with `ls -l`, how to move between folders with `cd` and how to start `bash` when the terminal opens in `sh`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. The folder `~/station` holds a small script, a file with a token and a folder of logs.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
