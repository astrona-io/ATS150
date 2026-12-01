# Default Permissions With Umask

When a program creates a file, it asks for a mode, and the kernel takes some bits away. The bits it takes away are the umask (user file-creation mask) of the process. The umask decides whether a new file can be read by the group or by everybody, so it matters every time a log, a key or a report is written.

Start `bash` and move into the practice folder:

```sh
bash
cd ~/flight
```

## Read the umask

`umask` prints the current value as four octal digits, and `umask -S` prints the permissions it leaves:

```sh
umask
umask -S
```

```text
0002
u=rwx,g=rwx,o=rx
```

The first digit is for special bits and is almost always `0`. The other three take bits away from owner, group and others: here `0` for owner, `0` for group and `2` (write) for others.

Create a file and a folder and look at their modes:

```sh
touch notes.txt
mkdir maps
ls -l
```

```text
total 4
drwxrwxr-x 2 student student  6 Dec  1 12:18 maps
-rw-rw-r-- 1 student student  0 Dec  1 12:18 notes.txt
-rw-r--r-- 1 student student 20 Dec  1 12:17 route.txt
```

## How the mode is worked out

Programs such as `touch` ask for `666` for a file, because a new file should not run. `mkdir` asks for `777` for a folder, because folders need `x`. The kernel then removes every bit that is set in the umask.

![Diagram: 666 minus umask 002 gives 664 for a file; 777 minus 002 gives 775 for a folder](images/umask-math.svg)

So `0002` gives `664` (`rw-rw-r--`) for files and `775` (`rwxrwxr-x`) for folders. The umask only removes bits. It never adds `x` to a file.

On Ubuntu, a normal user gets `0002` at login and `root` gets `0022`. The rule is set in `/etc/login.defs`: users with a private group of their own name get the group bits too, because nobody else is in that group. Check it with `sudo`:

```sh
sudo bash -c umask
```

```text
0022
```

## Change the umask for one shell

`umask` with a value changes it for the current shell and every program it starts. Try `0022`, which keeps the group from writing:

```sh
umask 0022
touch notes-22.txt
mkdir maps-22
ls -ld notes-22.txt maps-22
```

```text
drwxr-xr-x 2 student student 6 Dec  1 12:18 maps-22
-rw-r--r-- 1 student student 0 Dec  1 12:18 notes-22.txt
```

`0077` takes everything away from group and others, a good value while you write keys:

```sh
umask 0077
touch private.txt
mkdir private-maps
ls -ld private.txt private-maps
```

```text
drwx------ 2 student student 6 Dec  1 12:18 private-maps
-rw------- 1 student student 0 Dec  1 12:18 private.txt
```

The umask changes only new files. Files that exist keep their mode, so use `chmod` for them. Set the umask back:

```sh
umask 0002
```

## Change the umask for every new shell

A value typed in the shell is lost when the shell ends. `bash` reads `~/.bashrc` each time it starts, so a line there sets the umask for every new shell:

```sh
echo 'umask 0027' >> ~/.bashrc
tail -1 ~/.bashrc
```

```text
umask 0027
```

Start a new `bash` to try it, create a file and leave the new shell again:

```sh
bash
umask
touch report.txt
ls -l report.txt
exit
```

```text
0027
-rw-r----- 1 student student 0 Dec  1 12:19 report.txt
exit
```

The old shell keeps its value. `umask` there still prints `0002`.

## Clean up

Remove the line from `~/.bashrc`; `tail` then shows the line before it, `fi`. Then remove the practice files:

```sh
sed -i '/^umask 0027$/d' ~/.bashrc
tail -1 ~/.bashrc
rm -r notes.txt notes-22.txt private.txt report.txt maps maps-22 private-maps
```

```text
fi
```

> [!TIP]
> **Why this matters for Cloud Native:** a container gets its umask from the image and the runtime, usually `0022`. When a program writes files to a shared volume and other containers cannot change them, compare the umask of each container with the mode of the files.

> [!NOTE]
> Fedora and RHEL also give normal users a private group, and set the umask in `/etc/login.defs` and `/etc/profile`. Run `umask` to see the value on your system.

You can now predict the mode of every new file and set the umask that fits the work. A team still needs one more thing: new files in a shared folder must belong to the team's group, not to the private group of whoever wrote them.

## Common pitfalls

> [!WARNING]
> - The umask removes bits; it is not a mode. `umask 0644` does not give `644`; it gives `022` for files.
> - A new umask does not change files that already exist.
> - `umask` typed in one shell is lost at `exit`. Put it in `~/.bashrc` to keep it.
