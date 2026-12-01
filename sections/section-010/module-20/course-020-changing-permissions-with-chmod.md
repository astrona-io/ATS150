# Changing Permissions With Chmod

`hull-check.sh` cannot run, and `probe.env` holds a token that every user on the server can read. Both problems have the same fix: change the mode with `chmod` (change mode). The owner of a file, and `root`, may run `chmod` on it.

`chmod` takes the new permissions in one of two forms. The symbolic form, such as `u+x`, changes single bits and leaves the rest alone. The numeric form, such as `755`, sets all nine bits at once. Both are common, so you need to read and write both.

Start `bash` and move into the practice folder if you have not yet:

```sh
bash
cd ~/station
```

## The symbolic form

A symbolic mode has three parts: who, an operator and the permissions. Who is `u` (owner), `g` (group), `o` (others) or `a` (all three). The operator is `+` to add, `-` to remove or `=` to set exactly. The permissions are `r`, `w` and `x`.

Let the owner run the script:

```sh
chmod u+x hull-check.sh
ls -l hull-check.sh
```

```text
-rwxr--r-- 1 student student 40 Dec  1 12:13 hull-check.sh
```

Only the owner set changed. Now the script runs:

```sh
./hull-check.sh
```

```text
Hull pressure normal
```

To undo, remove the bit again:

```sh
chmod u-x hull-check.sh
ls -l hull-check.sh
```

```text
-rw-r--r-- 1 student student 40 Dec  1 12:13 hull-check.sh
```

You can name several sets at once. Take read away from group and others on the token file:

```sh
chmod go-r probe.env
ls -l probe.env
```

```text
-rw------- 1 student student 19 Dec  1 12:13 probe.env
```

`a-w` removes write from everybody, the owner too. Then even you cannot change the file:

```sh
chmod a-w probe.env
ls -l probe.env
echo "PROBE_MODE=test" >> probe.env
```

```text
-r-------- 1 student student 19 Dec  1 12:13 probe.env
bash: probe.env: Permission denied
```

Join several changes with a comma, without spaces. This puts the file back to `-rw-r--r--`:

```sh
chmod u+w,go+r probe.env
ls -l probe.env
```

```text
-rw-r--r-- 1 student student 19 Dec  1 12:13 probe.env
```

## The numeric form

In the numeric form, each permission has a value: `r` is 4, `w` is 2 and `x` is 1. Add the values in one set to get one digit, and write three digits: owner, group, others.

![Diagram: rwx r-x r-x as 4+2+1, 4+0+1, 4+0+1, which gives 755](images/octal-digits.svg)

The modes you meet most often:

- `755` (`rwxr-xr-x`): a script or a folder everybody may use, only the owner may change.
- `644` (`rw-r--r--`): a normal file everybody may read.
- `700` (`rwx------`): a private folder.
- `600` (`rw-------`): a private file, such as a key or a token.

Make the script runnable for everybody:

```sh
chmod 755 hull-check.sh
ls -l hull-check.sh
```

```text
-rwxr-xr-x 1 student student 40 Dec  1 12:13 hull-check.sh
```

Make the token private:

```sh
chmod 600 probe.env
ls -l probe.env
```

```text
-rw------- 1 student student 19 Dec  1 12:13 probe.env
```

Check it as another user. The playground has a second user, `vega-150`, and `sudo -u` runs one command as that user:

```sh
sudo -u vega-150 cat probe.env
```

```text
cat: probe.env: Permission denied
```

Close the folder of logs to everybody but you:

```sh
chmod 700 logs
ls -ld logs
```

```text
drwx------ 2 student student 22 Dec  1 12:13 logs
```

## Clean up

Put the three entries back to their starting modes, so you can practise again:

```sh
chmod 644 hull-check.sh probe.env
chmod 755 logs
ls -l
```

```text
total 8
-rw-r--r-- 1 student student 40 Dec  1 12:13 hull-check.sh
drwxr-xr-x 2 student student 22 Dec  1 12:13 logs
-rw-r--r-- 1 student student 19 Dec  1 12:13 probe.env
```

`chmod -R` changes a folder and everything inside it. Use it with care: `chmod -R 644` on a folder takes `x` away from every folder inside it, and then nobody can enter them.

> [!TIP]
> **Why this matters for cloud native:** Kubernetes mounts a Secret into a Pod as files, and the `defaultMode` field of the volume sets their mode, `0644` unless you choose. Tools such as `ssh` refuse a private key that others can read, so `0600` and `0400` are the values you set most often.

> [!NOTE]
> Fedora and RHEL use the same `chmod`, with the same symbolic and numeric forms.

## Common pitfalls

> [!WARNING]
> - `chmod 777` lets every user on the server change the file. It hides a problem instead of fixing it; find out who needs which bit.
> - `chmod 600` on a folder takes away `x`, so even you cannot enter it. Folders need `x`: use `700`, not `600`.
> - `chmod +x` without a who adds `x` for everybody, not only the owner.
