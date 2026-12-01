# Guided Practice: Users And Root

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`, and `student` may use `sudo` without a password.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. Run `whoami` and `id`, then find your line with `grep student /etc/passwd`.
2. Try `cat /etc/shadow`, then compare `ls -l /etc/passwd /etc/shadow`.
3. Run `sudo whoami`, then open a `root` shell with `sudo -i`, run `whoami` and leave it with `exit`.
4. Create a user with `sudo useradd -m -s /bin/bash nova-150`, set a password with `sudo passwd nova-150` and check it with `sudo passwd -S nova-150`.
5. Add the user to the `sudo` group with `sudo usermod -aG sudo nova-150` and check it with `sudo -l -U nova-150`.

## Clean up

Remove the user and its home folder:

```sh
sudo userdel -r nova-150
```

Leave `bash` with `exit`. The playground is removed when you finish the module.
