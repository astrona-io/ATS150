---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. Read the mode with `stat -c '%a %n' launch.sh secrets.env keys` and compare it with the mode the task asks for.

## launch.sh is 777 or 775

The script runs, but the group or everybody may change it. The task allows writing for the owner only: `chmod 755 launch.sh`.

## launch.sh is 744

`chmod u+x` lets only the owner run it. Everybody must be able to run it: `chmod 755 launch.sh`.

## secrets.env is 640 or 400

`640` still lets the group read it, and `400` takes write from the owner. The task asks for `rw-------`: `chmod 600 secrets.env`.

## keys is 600

A folder without `x` cannot be entered, so the owner cannot use it either. Use `chmod 700 keys`.

## The content of launch.sh changed

The check compares the script with the original. Do not edit it; only change its mode.
