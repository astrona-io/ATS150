# Users And Root

Every command you run on Linux runs as a user. The user decides which files the command may read and change, so the same `cat` works for one person and fails for another. One user, `root`, may do everything, and a mistake made as `root` can break the whole system.

This module explains how Linux knows who you are, where it keeps the accounts, and why `root` is special. Then it shows the safe way to work as `root` for one command at a time with `sudo`, and how to create a new user who may do the same.

## What you will learn

After this module, you can:

- show your user name, user ID and groups with `whoami` and `id`;
- read a line of `/etc/passwd` and explain what `/etc/shadow` and `/etc/group` hold;
- explain why `root` (user ID 0) can do everything;
- run one command as `root` with `sudo`, and open a `root` shell with `sudo -i`;
- create a user with `useradd`, set its password with `passwd`, add it to the `sudo` group with `usermod`, and remove it with `userdel`.

## How the module is laid out

**Accounts And The Root User** explains user IDs, the account files and `root`. **Sudo And New Users** shows how to run commands as `root` and how to create a user who may use `sudo`. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to type a command with options and arguments, how to read a file with `cat` and how to start `bash` when the terminal opens in `sh`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`, and `student` may use `sudo`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
