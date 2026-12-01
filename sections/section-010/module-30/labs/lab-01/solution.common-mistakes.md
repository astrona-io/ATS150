---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. `stat -c '%a %U %G %n' /srv/crew-150 /srv/crew-150/manifest.txt` shows the mode, owner and group of both.

## vega-150 is not in the group

`getent group crew-150` must list `student,vega-150`. Add the missing user with `sudo usermod -aG crew-150 vega-150`.

## The folder has the mode 770 or 2775

`770` has no setgid, and `2775` lets everybody enter. Run `sudo chmod 2770 /srv/crew-150`.

## The folder belongs to student

`sudo mkdir` makes the folder as `root:root`, and `chown student` gives it to the wrong owner. Run `sudo chown root:crew-150 /srv/crew-150`.

## A new shell does not start with 0007

The line must be in `~/.bashrc` of `student`, not only typed in the shell. Check it with `bash -ic umask`. A second `umask` line later in the file wins, so remove it.

## manifest.txt has the mode 664 or the group student

The file was written before the umask or the setgid bit was set. Fix it with `chmod 660 /srv/crew-150/manifest.txt` and `chgrp crew-150 /srv/crew-150/manifest.txt`.

## manifest.txt belongs to root

It was written with `sudo`. Remove it with `sudo rm /srv/crew-150/manifest.txt` and write it again as `student`.
