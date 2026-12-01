# Accounts And The Root User

When you log in, Linux does not remember your name. It remembers a number. Every file you create and every program you start is marked with that number, and the kernel compares it with the owner of a file before it lets you open the file. To understand permissions, you first need to know which number you are and where Linux keeps it.

The terminal on your playground starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Who you are

A user account is the identity that Linux gives to a person or a program. Each account has a name, such as `student`, and a user ID (UID), the number the kernel really uses. `whoami` prints your user name:

```sh
whoami
```

```text
student
```

`id` prints the numbers too:

```sh
id
```

```text
uid=1001(student) gid=1001(student) groups=1001(student)
```

`uid` is your user ID. `gid` is the group ID of your primary group. A group is a named set of users that can share access to files. Your primary group is the group that new files get. On Ubuntu, every new user gets a primary group of their own with the same name, here `student`. `groups=` lists every group you are a member of. The numbers on your playground can differ, because they depend on the order in which the accounts were created.

## The account files

Linux keeps the accounts in plain text files in `/etc`. Anyone can read `/etc/passwd`, which lists every account, one per line. Look at your own line:

```sh
grep student /etc/passwd
```

```text
student:x:1001:1001::/home/student:/bin/bash
```

The line has seven fields split by colons. The drawing below names each one.

![Diagram: the seven fields of a line in /etc/passwd](images/passwd-line.svg)

The name and the numbers you know from `id`. The comment field is empty here; it can hold a full name. The home folder is where your own files live, and the login shell is the program that starts when you log in. The `x` in the second field means that the password is not in this file. It is in `/etc/shadow`, which a normal user may not read:

```sh
cat /etc/shadow
```

```text
cat: /etc/shadow: Permission denied
```

`ls -l` shows why. The owner `root` may read and write both files. Everybody may read `/etc/passwd`, but only `root` and the group `shadow` may read `/etc/shadow`:

```sh
ls -l /etc/passwd /etc/shadow
```

```text
-rw-r--r-- 1 root root   980 Dec  1 12:08 /etc/passwd
-rw-r----- 1 root shadow 561 Dec  1 12:08 /etc/shadow
```

`/etc/shadow` stores a hash of each password, not the password itself. A hash is the output of a one-way function: Linux can check a typed password against it, but nobody can turn it back into the password. The third account file, `/etc/group`, lists every group and its members:

```sh
grep student /etc/group
```

```text
student:x:1001:
```

The fields are the group name, a password field that is not used, the group ID (GID) and the list of extra members. The list is empty because `student` is in this group as its primary group, not as an extra member.

## The root user

The first line of `/etc/passwd` is always `root`:

```sh
grep -E '^(root|daemon):' /etc/passwd
```

```text
root:x:0:0:root:/root:/bin/bash
daemon:x:1:1:daemon:/usr/sbin:/usr/sbin/nologin
```

`root` is the administrator account, and its user ID is 0. The kernel skips the permission checks for user ID 0, so `root` can read every file, change every file and stop every program. Its home folder is `/root`, not a folder in `/home`.

The second line shows a different kind of account. `daemon` is a system account: an account for a program, not a person. Its login shell `/usr/sbin/nologin` refuses every login. Services such as a web server run as system accounts like this, so a bug in the service can only touch the files of that account. On Ubuntu, system accounts have user IDs below 1000, and people get 1000 and higher.

Because `root` can do everything, a typing mistake as `root` can delete the whole system. That is why you work as a normal user and become `root` only for the commands that need it.

> [!TIP]
> **Why this matters for cloud native:** a container image sets the user its program runs as, and many images still run as `root` (user ID 0). Kubernetes lets you refuse that with `runAsNonRoot: true` and pick a number with `runAsUser`. The kernel checks those numbers exactly as it checks yours.

> [!NOTE]
> Fedora and RHEL use the same three files, the same fields and user ID 0 for `root`. Their normal users also start at user ID 1000.

These commands only read information, so there is nothing to undo. You now know that Linux identifies you by a user ID, that the accounts live in `/etc/passwd`, `/etc/shadow` and `/etc/group`, and that user ID 0 is `root`. The open question is how a normal user runs the few commands that need `root`.

## Common pitfalls

> [!WARNING]
> - The kernel checks numbers, not names. Two names with the same user ID are the same user to the kernel.
> - `groups=` in `id` lists the groups of your current login. A group added to you later shows up only after you log in again.
> - Never edit `/etc/passwd`, `/etc/shadow` or `/etc/group` by hand. A broken line can lock every user out. Use the commands that change them.
