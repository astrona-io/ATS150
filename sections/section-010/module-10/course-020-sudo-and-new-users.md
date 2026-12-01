# Sudo And New Users

Some work needs `root`: creating a user, installing a package, changing a file in `/etc`. Logging in as `root` for that work is risky, because every command you then type runs without permission checks. The safer way is to stay a normal user and borrow the rights of `root` for one command at a time. That is what `sudo` does.

Start `bash` first if your terminal is still in `sh`:

```sh
bash
```

## Run one command as root

Try to create a user as `student`. `useradd` must change `/etc/passwd`, and only `root` may write that file:

```sh
useradd nova-150
```

```text
useradd: Permission denied.
useradd: cannot lock /etc/passwd; try again later.
```

`sudo` (short for "superuser do") runs the command after it as `root`. It first checks its rules, in the file `/etc/sudoers` and the folder `/etc/sudoers.d/`, to see if you are allowed. Put `sudo` in front of a command and the command runs with user ID 0:

```sh
sudo whoami
```

```text
root
```

The drawing below shows the steps.

![Diagram: sudo checks its rules, asks for your password, then runs one command as root](images/sudo-flow.svg)

On a normal Ubuntu server, `sudo` asks for your own password, not the password of `root`, and then remembers it for 15 minutes. On your playground, `sudo` runs without a password, because the playground allows `student` to do so.

When you need many commands as `root`, `sudo -i` opens a shell as `root`. The prompt changes from `$` to `#` so you can see it:

```sh
sudo -i
```

```text
root@starport:~#
```

Your prompt shows your own host name instead of `starport`. Type `exit` to go back to `student`, and keep the `root` shell for as short a time as you can:

```sh
exit
```

```text
logout
```

## Create a user

`useradd` creates an account. Without options, it does not create a home folder, and the login shell is `sh`. Give it `-m` to make the home folder and `-s /bin/bash` to set the shell:

```sh
sudo useradd -m -s /bin/bash nova-150
```

`useradd` prints nothing when it works. Check the new line in `/etc/passwd`, and the user ID and groups:

```sh
grep nova-150 /etc/passwd
id nova-150
```

```text
nova-150:x:1003:1003::/home/nova-150:/bin/bash
uid=1003(nova-150) gid=1003(nova-150) groups=1003(nova-150)
```

`useradd` picked the next free user ID and made a primary group with the same name. The home folder belongs to the new user:

```sh
ls -ld /home/nova-150
```

```text
drwxr-x--- 2 nova-150 nova-150 57 Dec  1 12:10 /home/nova-150
```

On Ubuntu, `adduser nova-150` is a friendlier command that does the same and asks for the password and the full name. This course uses `useradd`, because it works the same on every distribution.

## Set a password

The new account has no password yet, so nobody can log in with it. `passwd -S` prints the password status; `L` means locked:

```sh
sudo passwd -S nova-150
```

```text
nova-150 L 2026-12-01 0 99999 7 -1
```

`passwd` with a user name sets the password of that user. It asks twice and does not show what you type:

```sh
sudo passwd nova-150
```

```text
New password: 
Retype new password: 
passwd: password updated successfully
```

Run `sudo passwd -S nova-150` again and the second field is `P`, a usable password. Without a user name, `passwd` changes your own password and first asks for the current one.

## Allow the user to use sudo

On Ubuntu, the rules of `sudo` allow every member of the group `sudo` to run any command as `root`. So you do not edit the rules; you add the user to the group. `usermod` changes an account, `-G` names a group, and `-a` (append) keeps the groups the user already has:

```sh
sudo usermod -aG sudo nova-150
groups nova-150
```

```text
nova-150 : nova-150 sudo
```

`sudo -l -U` lists what a user may run with `sudo`. The last line says that `nova-150` may run every command as every user:

```sh
sudo -l -U nova-150
```

```text
Matching Defaults entries for nova-150 on starport:
    env_reset, mail_badpass,
    secure_path=/usr/local/sbin\:/usr/local/bin\:/usr/sbin\:/usr/bin\:/sbin\:/bin\:/snap/bin,
    use_pty

User nova-150 may run the following commands on starport:
    (ALL : ALL) ALL
```

> [!NOTE]
> On Fedora and RHEL, the group that may use `sudo` is called `wheel`, not `sudo`. Use `sudo usermod -aG wheel nova-150` there. `useradd`, `passwd`, `usermod` and `userdel` work the same.

## Undo: remove the rights and the user

`gpasswd -d` removes a user from one group. Use it to take away the `sudo` rights and keep the account:

```sh
sudo gpasswd -d nova-150 sudo
```

```text
Removing user nova-150 from group sudo
```

`userdel -r` removes the account and its home folder. The message about the mail spool only says that the user never had a mailbox:

```sh
sudo userdel -r nova-150
id nova-150
```

```text
userdel: nova-150 mail spool (/var/mail/nova-150) not found
id: ‘nova-150’: no such user
```

> [!TIP]
> **Why this matters for Cloud Native:** the same rule of least privilege runs through Cloud Native tools. A container should run as a normal user, and Kubernetes gives each program only the rights its job needs. Granting `sudo` to a whole team is the server version of giving every pod administrator rights.

You can now run one command as `root` with `sudo`, open a `root` shell when you must, and create, change and remove a user who may use `sudo`. Every change went through a command, and every one has its undo.

## Common pitfalls

> [!WARNING]
> - `usermod -G sudo` without `-a` replaces all the extra groups of the user with `sudo` alone. Always use `-aG`.
> - `useradd` without `-m` creates no home folder, and without `-s /bin/bash` the user gets `sh`. Add both.
> - A new group membership counts only for new logins. A user who is logged in must log out and in again before `sudo` works.
> - On Fedora and RHEL, the group is `wheel`. Adding a user to a group named `sudo` there gives no rights.
