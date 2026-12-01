# Share A Folder With A Group — Solution

You solve this lab with `groupadd`, `usermod`, `chown`, `chmod`, a line in `~/.bashrc` and `newgrp`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and read the request:

```sh
bash
cd ~/shared-150-010-03-01
cat share-request.txt
umask
```

```text
Group: crew-150 (members: student, vega-150)
Shared folder: /srv/crew-150 (owner root, group crew-150)
New files in the folder belong to crew-150 and the group can change them. Nobody else can read them.
0002
```

## Step 2: create the group (check `crew-group`)

Create the group and add both users. Keep `-a`, so no other group is lost:

```sh
sudo groupadd crew-150
sudo usermod -aG crew-150 student
sudo usermod -aG crew-150 vega-150
getent group crew-150
```

```text
crew-150:x:1004:student,vega-150
```

Your running shell does not have the group yet. `id` still shows only `groups=1001(student)` until a new login.

## Step 3: create the shared folder (check `shared-folder`)

The folder belongs to `root` and the group. `2770` gives the owner and the group every permission, others nothing, and sets the setgid bit (`2`), so new files get the folder's group:

```sh
sudo mkdir /srv/crew-150
sudo chown root:crew-150 /srv/crew-150
sudo chmod 2770 /srv/crew-150
ls -ld /srv/crew-150
```

```text
drwxrws--- 2 root crew-150 6 Dec  1 12:07 /srv/crew-150
```

## Step 4: set the umask for every new shell (check `umask`)

The umask `0007` keeps every bit for the owner and the group, and takes every bit from others. `bash` reads `~/.bashrc` each time it starts:

```sh
echo 'umask 0007' >> ~/.bashrc
tail -1 ~/.bashrc
```

```text
umask 0007
```

## Step 5: create the manifest (check `manifest`)

Your shell is not in `crew-150` yet, so it cannot enter the folder:

```sh
touch /srv/crew-150/test.txt
```

```text
touch: cannot touch '/srv/crew-150/test.txt': Permission denied
```

`newgrp crew-150` starts a new shell with the group, and that shell reads `~/.bashrc`, so it has the new umask:

```sh
newgrp crew-150
id
umask
```

```text
uid=1001(student) gid=1004(crew-150) groups=1004(crew-150),1001(student)
0007
```

Create the file and check it. The umask `0007` turns `666` into `660`, and setgid gave it the group `crew-150`:

```sh
cd /srv/crew-150
echo 'Fuel 1500' > manifest.txt
ls -l
```

```text
total 4
-rw-rw---- 1 student crew-150 10 Dec  1 12:07 manifest.txt
```

Leave the `newgrp` shell with `exit`.

## Step 6: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `chmod 770` without the `2` leaves `manifest.txt` in the group `student`.
> - A file written with the umask `0002` gets `664`, so others may read it. Set the umask before you create the file, or fix it with `chmod 660`.
> - `sudo` writes the file as `root`. Create `manifest.txt` as `student`.
