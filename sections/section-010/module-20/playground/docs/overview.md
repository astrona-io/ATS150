# Guided Practice: File Permissions

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`, and `student` may use `sudo` without a password. A second user, `vega-150`, lets you test what other users may do.

The folder `~/station` holds:

- `hull-check.sh`, a small script with the mode `644`;
- `probe.env`, a file with a token and the mode `644`;
- `logs`, a folder with the mode `755` and the file `day1.txt` inside.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
cd ~/station
```

## Things to try

1. Read the modes with `ls -l` and `stat -c '%a %A %n' *`.
2. Try `./hull-check.sh`, then add `x` for the owner with `chmod u+x hull-check.sh` and run it again.
3. Take `x` away from the folder with `chmod u-x logs`, then try `ls logs` and `cat logs/day1.txt`. Put it back with `chmod u+x logs`.
4. Make the token private with `chmod 600 probe.env` and try `sudo -u vega-150 cat probe.env`.

## Clean up

Put the starting modes back:

```sh
chmod 644 hull-check.sh probe.env
chmod 755 logs
```

Leave `bash` with `exit`. The playground is removed when you finish the module.
