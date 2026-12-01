# Owners And Groups

Every file has exactly one owner and exactly one group. The owner set of the mode applies to the owner, and the group set applies to every member of the group. To let a team work on a file, you put the team in a group and give the file to that group. This part shows how.

Start `bash` and move into the practice folder:

```sh
bash
cd ~/flight
```

## Change the owner with chown

Look at the owner and the group of the file. They are the third and fourth columns of `ls -l`:

```sh
ls -l route.txt
```

```text
-rw-r--r-- 1 student student 20 Dec  1 12:17 route.txt
```

`chown` (change owner) gives a file to another user. Only `root` may do that, even for your own file, so that no user can hand files to somebody else:

```sh
chown vega-150 route.txt
```

```text
chown: changing ownership of 'route.txt': Operation not permitted
```

With `sudo` it works. Only the owner column changes:

```sh
sudo chown vega-150 route.txt
ls -l route.txt
```

```text
-rw-r--r-- 1 vega-150 student 20 Dec  1 12:17 route.txt
```

Give the file back to `student`:

```sh
sudo chown student route.txt
ls -l route.txt
```

```text
-rw-r--r-- 1 student student 20 Dec  1 12:17 route.txt
```

## Create a group and add members

A group is a named list of users, kept in `/etc/group`. `groupadd` creates one. The line has four fields: name, `x`, group ID and the members, which is empty for now:

```sh
sudo groupadd pilots-150
getent group pilots-150
```

```text
pilots-150:x:1003:
```

`getent` reads the account databases, here the groups. Add `student` and `vega-150` with `usermod -aG`, and keep `-a`, so no other group is lost:

```sh
sudo usermod -aG pilots-150 student
sudo usermod -aG pilots-150 vega-150
getent group pilots-150
```

```text
pilots-150:x:1003:student,vega-150
```

Now compare what the system knows with what your shell has. `id` with no name shows the groups of the running shell; `id -nG student` reads the files:

```sh
id
id -nG student
```

```text
uid=1001(student) gid=1001(student) groups=1001(student)
student pilots-150
```

The shell does not have the new group yet. Linux gives a process its groups when the login starts, and a running shell keeps them. Until you log in again, you cannot use the group:

```sh
chgrp pilots-150 route.txt
```

```text
chgrp: changing group of 'route.txt': Operation not permitted
```

## Use the new group after a new login

`sudo -iu student` starts a new login shell as `student`, which reads the groups again. On a real server, you log out and log in again instead:

```sh
sudo -iu student
id
```

```text
uid=1001(student) gid=1001(student) groups=1001(student),1003(pilots-150)
```

Now `chgrp` (change group) works without `sudo`. The owner of a file may give it to any group the owner is a member of:

```sh
cd ~/flight
chgrp pilots-150 route.txt
ls -l route.txt
```

```text
-rw-r--r-- 1 student pilots-150 20 Dec  1 12:17 route.txt
```

`chown` changes both at once with `owner:group`. Try it, then put the file back:

```sh
sudo chown vega-150:pilots-150 route.txt
ls -l route.txt
sudo chown student:student route.txt
ls -l route.txt
```

```text
-rw-r--r-- 1 vega-150 pilots-150 20 Dec  1 12:17 route.txt
-rw-r--r-- 1 student student 20 Dec  1 12:17 route.txt
```

Leave the login shell with `exit`. Keep the group `pilots-150`: the shared folder uses it. To remove it later, run `sudo gpasswd -d vega-150 pilots-150`, the same for `student`, and then `sudo groupdel pilots-150`.

> [!TIP]
> **Why this matters for cloud native:** the `securityContext` of a Kubernetes Pod sets `runAsUser`, `runAsGroup` and `fsGroup`. With `fsGroup`, Kubernetes changes the group of the files in a volume, exactly as `chgrp` does, so a container that runs as a normal user can still write to them.

> [!NOTE]
> Fedora and RHEL use the same `chown`, `chgrp`, `groupadd`, `usermod -aG` and `gpasswd` commands.

You can now give a file to another owner or group and add users to a group. One question is still open: which owner, group and mode does a file get when somebody creates it?

## Common pitfalls

> [!WARNING]
> - A new group membership works only after a new login. `id` without a name shows what the shell has; `id -nG <user>` shows what the files say.
> - `chown` always needs `root`. `chgrp` works without `sudo` only for your own files and your own groups.
> - `usermod -G` without `-a` replaces every extra group of the user.
