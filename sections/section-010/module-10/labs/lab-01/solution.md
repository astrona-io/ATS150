# Create A User Who May Use Sudo — Solution

You solve this lab with `useradd`, `passwd`, `usermod` and `id`, each run with `sudo` where it changes an account. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and read the request:

```sh
bash
cd ~/users-150-010-01-01
cat access-request.txt
```

```text
New operator: orion-150
Login shell: /bin/bash
Home folder: /home/orion-150
Rights: may run commands as root with sudo
```

The user does not exist yet:

```sh
id orion-150
```

```text
id: ‘orion-150’: no such user
```

## Step 2: create the user (check `account`)

`-m` creates the home folder and `-s` sets the login shell. `useradd` changes `/etc/passwd`, so it needs `sudo`:

```sh
sudo useradd -m -s /bin/bash orion-150
getent passwd orion-150
ls -ld /home/orion-150
```

```text
orion-150:x:1003:1003::/home/orion-150:/bin/bash
drwxr-x--- 2 orion-150 orion-150 57 Dec  1 12:06 /home/orion-150
```

The user ID on your lab VM can be another number.

## Step 3: set a password (check `password`)

`passwd` asks for the new password twice and does not show it:

```sh
sudo passwd orion-150
```

```text
New password: 
Retype new password: 
passwd: password updated successfully
```

`P` in the second field means the account now has a usable password:

```sh
sudo passwd -S orion-150
```

```text
orion-150 P 2026-12-01 0 99999 7 -1
```

## Step 4: allow sudo (check `sudo-group`)

On Ubuntu, members of the group `sudo` may run every command as `root`. Add the user to it, and keep `-a` so no other group is lost:

```sh
sudo usermod -aG sudo orion-150
id orion-150
```

```text
uid=1003(orion-150) gid=1003(orion-150) groups=1003(orion-150),27(sudo)
```

`sudo -l -U orion-150` confirms it; its last line is `(ALL : ALL) ALL`.

## Step 5: save the user ID (check `uid-answer`)

`id -u` prints only the user ID. Send it into the file:

```sh
id -u orion-150 > uid.txt
cat uid.txt
```

```text
1003
```

## Step 6: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To undo the work on your own machine, run `sudo userdel -r orion-150` and `rm uid.txt`.

## Common pitfalls

> [!WARNING]
> - `useradd orion-150` without `-m` and `-s /bin/bash` creates no home folder and gives the shell `sh`. Remove the user with `sudo userdel -r orion-150` and create it again with both options.
> - `usermod -G sudo` without `-a` replaces the extra groups. Here it gives the same result, but on a real account it removes every other group.
> - On Fedora and RHEL the group is `wheel`. This lab VM runs Ubuntu, so the group is `sudo`.
