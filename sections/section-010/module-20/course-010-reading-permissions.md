# Reading Permissions

You wrote a small script, but when you try to run it, Linux says `Permission denied`. You own the file and you can read it, so what is missing? The answer is in the first ten characters of `ls -l`. Once you can read them, most `Permission denied` errors explain themselves.

Start `bash` and move into the practice folder:

```sh
bash
cd ~/station
```

## The permission string

List the folder with `ls -l`:

```sh
ls -l
```

```text
total 8
-rw-r--r-- 1 student student 40 Dec  1 12:13 hull-check.sh
drwxr-xr-x 2 student student 22 Dec  1 12:13 logs
-rw-r--r-- 1 student student 19 Dec  1 12:13 probe.env
```

The dates on your playground differ. The first column, such as `-rw-r--r--`, is the permission string, also called the mode. The third and fourth columns are the owner (here `student`) and the group (also `student`) of each entry.

The first character is the file type: `-` for a regular file, `d` for a directory (a folder) and `l` for a symbolic link. The other nine characters are three sets of three. The drawing below splits `-rwxr-xr-x`.

![Diagram: the file type and the three permission sets of -rwxr-xr-x](images/mode-string.svg)

The first set is for the owner (`u`, user), the second for members of the file's group (`g`) and the third for everybody else (`o`, others). In each set, `r` means read, `w` means write and `x` means execute. A `-` means that permission is off.

Linux checks only one set for each user. If you are the owner, it uses the owner set. If you are not the owner but you are in the group, it uses the group set. Everybody else gets the others set.

## What the bits mean for a file

For a file, the three permissions are simple:

- `r`: read the content, for example with `cat`.
- `w`: change the content.
- `x`: run the file as a program.

Now the error has an answer. `hull-check.sh` is `-rw-r--r--`: you may read and write it, but nobody may run it:

```sh
./hull-check.sh
```

```text
bash: ./hull-check.sh: Permission denied
```

You can still read the script and run it through `bash`, because then `bash` is the program and the script is only a file it reads. `bash hull-check.sh` prints `Hull pressure normal`.

Some system files show other letters in the `x` place. Compare a normal configuration file with the program `passwd`:

```sh
ls -l /usr/bin/passwd /etc/hostname
```

```text
-rw-r--r-- 1 root root     9 Dec  1 12:01 /etc/hostname
-rwsr-xr-x 1 root root 72056 May 30  2024 /usr/bin/passwd
```

The `s` in the owner set of `passwd` is the setuid bit. It makes the program run as its owner, `root`, so that any user can change their own password in `/etc/shadow`. Only a few system programs need it, and you rarely set it yourself.

## What the bits mean for a folder

For a folder, the same letters mean something different:

- `r`: list the names in the folder, for example with `ls`.
- `w`: create, rename and delete entries in the folder.
- `x`: enter the folder with `cd` and reach the files inside it.

The `x` on a folder surprises many people. Take it away from yourself on `logs`, and try to use the folder (the `chmod` command that changes the bits comes next; here it only removes `x` for the owner):

```sh
chmod u-x logs
ls -ld logs
ls logs
cat logs/day1.txt
cd logs
```

```text
drw-r-xr-x 2 student student 22 Dec  1 12:13 logs
day1.txt
cat: logs/day1.txt: Permission denied
bash: cd: logs: Permission denied
```

`r` still lets `ls` read the names, but without `x` you cannot open a file inside or enter the folder, even though `day1.txt` itself is readable. Put the bit back:

```sh
chmod u+x logs
```

`stat` prints the mode in two forms, which helps when you check your work. `%a` is the mode as a number, a form you meet next, and `%A` is the string:

```sh
stat -c '%a %A %n' hull-check.sh probe.env logs
```

```text
644 -rw-r--r-- hull-check.sh
644 -rw-r--r-- probe.env
755 drwxr-xr-x logs
```

> [!TIP]
> **Why this matters for Cloud Native:** when a container fails with `Permission denied`, the cause is often a file in the image owned by `root` with the mode `-rw-------`, read by a program that runs as a normal user. `ls -l` inside the container shows it at once.

> [!NOTE]
> Fedora and RHEL print the same permission string. On a system with SELinux enabled, `ls -l` adds a `.` after the string, such as `-rw-r--r--.`, to show that the file has an SELinux label. The nine permission characters mean the same.

You can now read the type, the owner set, the group set and the others set of any entry, and you know that `x` means "run" on a file and "enter" on a folder. The next step is to change the bits on purpose.

## Common pitfalls

> [!WARNING]
> - Linux uses only one set per user: the owner set for the owner, even when the group set allows more.
> - A readable file inside a folder without `x` is still out of reach. Check every folder on the path with `ls -ld`.
> - `w` on a file does not let you delete it. Deleting needs `w` on the folder that holds it.
