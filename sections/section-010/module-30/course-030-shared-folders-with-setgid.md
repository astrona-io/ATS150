# Shared Folders With Setgid

A team wants one folder where every member can create and change files, and nobody else can look in. A group and a folder mode get you most of the way. But a new file gets the primary group of the user who creates it, so the next member cannot change it. The setgid bit on the folder fixes that.

This part uses the group `pilots-150` with the members `student` and `vega-150`. If you removed it, create it again with `sudo groupadd pilots-150` and the two `sudo usermod -aG pilots-150` commands. Start a new login so your shell has the group:

```sh
sudo -iu student
id -nG
```

```text
student pilots-150
```

## Build the folder

Create the folder in `/srv`, the usual place for data a server shares. Give it to `root` and the group, and set the mode `2770`:

```sh
sudo mkdir /srv/flight-plans-150
sudo chown root:pilots-150 /srv/flight-plans-150
sudo chmod 2770 /srv/flight-plans-150
ls -ld /srv/flight-plans-150
```

```text
drwxrws--- 2 root pilots-150 6 Dec  1 12:19 /srv/flight-plans-150
```

The last three digits, `770`, give the owner and the group every permission and others nothing. The first digit holds the special bits: `4` is setuid, `2` is setgid and `1` is the sticky bit. Here `2` sets setgid, which `ls` shows as `s` in place of the group's `x`.

![Diagram: a file created in a setgid folder gets the folder's group pilots-150, not the creator's group student](images/setgid-folder.svg)

On a folder, setgid means: a new file or folder inside gets the group of this folder, not the primary group of its creator. A new folder inside also gets the setgid bit.

## Use the folder as two users

Create a file in the folder and look at its group:

```sh
cd /srv/flight-plans-150
echo 'Leg 2: Moon to Mars' > leg-2.txt
ls -l leg-2.txt
```

```text
-rw-rw-r-- 1 student pilots-150 20 Dec  1 12:19 leg-2.txt
```

The file belongs to `pilots-150`, and the umask `0002` left `rw` for the group. So the other member can change it. `sudo -u vega-150` runs one command as `vega-150`:

```sh
sudo -u vega-150 bash -c 'echo "checked by vega" >> /srv/flight-plans-150/leg-2.txt'
cat leg-2.txt
```

```text
Leg 2: Moon to Mars
checked by vega
```

A user outside the group gets nothing. The system user `nobody` is in no group:

```sh
sudo -u nobody ls /srv/flight-plans-150
```

```text
ls: cannot open directory '/srv/flight-plans-150': Permission denied
```

## What happens without setgid

To see why the bit matters, take it away and create another file:

```sh
sudo chmod g-s /srv/flight-plans-150
ls -ld /srv/flight-plans-150
touch leg-3.txt
ls -l leg-3.txt
```

```text
drwxrwx--- 2 root pilots-150 23 Dec  1 12:19 /srv/flight-plans-150
-rw-rw-r-- 1 student student 0 Dec  1 12:19 leg-3.txt
```

The new file belongs to the private group `student`, so `vega-150` may only read it, through the others set. Put the bit back with `sudo chmod g+s /srv/flight-plans-150`. Files that exist keep their group; fix them with `chgrp`.

## The sticky bit and setuid

Two more special bits show up on every Ubuntu system. `stat` shows all three with their numbers:

```sh
stat -c '%a %A %n' /srv/flight-plans-150 /tmp /usr/bin/passwd
```

```text
2770 drwxrws--- /srv/flight-plans-150
1777 drwxrwxrwt /tmp
4755 -rwsr-xr-x /usr/bin/passwd
```

`/tmp` has the sticky bit (`1`, shown as `t`). Every user may create files there, but only the owner of a file may delete or rename it. `/usr/bin/passwd` has setuid (`4`, shown as `s` in the owner set): it runs as its owner, `root`, so a user can change their own password. Setuid on a file you write yourself is a security risk; leave it to the system.

## Clean up

Leave the folder, remove it and the group. `gpasswd -d` removes a member from a group:

```sh
cd ~
sudo rm -r /srv/flight-plans-150
sudo gpasswd -d vega-150 pilots-150
sudo gpasswd -d student pilots-150
sudo groupdel pilots-150
exit
```

```text
Removing user vega-150 from group pilots-150
Removing user student from group pilots-150
logout
```

> [!TIP]
> **Why this matters for Cloud Native:** when a Kubernetes Pod sets `fsGroup`, Kubernetes gives the files in the volume that group and sets the setgid bit on its folders, the same pattern as here. New files from every container in the Pod then belong to the shared group.

> [!NOTE]
> Fedora and RHEL use the same setgid, sticky and setuid bits. On a system with SELinux enforcing, a shared folder can also need the right SELinux label.

You can now build a folder a team shares: a group, the mode `2770` and a umask that leaves `rw` for the group. When the users' umask is `0022`, the group can read new files but not change them, so the umask matters as much as the folder.

## Common pitfalls

> [!WARNING]
> - `chmod 770` without the `2` leaves new files in the creator's private group.
> - Setgid on the folder sets the group, not the mode. With the umask `0022`, the group still cannot write new files.
> - A user added to the group must log in again before the folder works for them.
