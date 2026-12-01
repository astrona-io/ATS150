# Fix The Permissions Of A Script And A Secret — Solution

You solve this lab with `chmod` in numeric form. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and list it:

```sh
bash
cd ~/perms-150-010-02-01
ls -l
```

```text
total 8
drwxr-xr-x 2 student student 24 Dec  1 12:06 keys
-rw-r--r-- 1 student student 40 Dec  1 12:06 launch.sh
-rw-r--r-- 1 student student 21 Dec  1 12:06 secrets.env
```

All three can be read by everybody, and nothing can run:

```sh
./launch.sh
```

```text
bash: ./launch.sh: Permission denied
```

## Step 2: make the script runnable (check `launch-script`)

Everybody may run it, and only the owner may change it: `rwxr-xr-x`, which is `755`:

```sh
chmod 755 launch.sh
ls -l launch.sh
./launch.sh
```

```text
-rwxr-xr-x 1 student student 40 Dec  1 12:06 launch.sh
Launch checks passed
```

## Step 3: make the secrets private (check `secrets-file`)

The owner reads and writes, nobody else gets anything: `rw-------`, which is `600`:

```sh
chmod 600 secrets.env
ls -l secrets.env
```

```text
-rw------- 1 student student 21 Dec  1 12:06 secrets.env
```

## Step 4: close the folder (check `keys-folder`)

A folder needs `x` to be entered, so the private mode is `rwx------`, which is `700`, not `600`:

```sh
chmod 700 keys
ls -ld keys
```

```text
drwx------ 2 student student 24 Dec  1 12:06 keys
```

Check all three at once:

```sh
stat -c '%a %A %n' launch.sh secrets.env keys
```

```text
755 -rwxr-xr-x launch.sh
600 -rw------- secrets.env
700 drwx------ keys
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To undo the work, run `chmod 644 launch.sh secrets.env` and `chmod 755 keys`.

## Common pitfalls

> [!WARNING]
> - `chmod +x launch.sh` gives `rwxr-xr-x` only when the mode was `644`; the numeric `755` always gives the exact mode.
> - `chmod 600 keys` takes `x` from the folder, so even the owner cannot open `keys/beacon.key`. Use `700`.
> - `chmod 777` makes the script run, but lets every user change it, and the check fails.
