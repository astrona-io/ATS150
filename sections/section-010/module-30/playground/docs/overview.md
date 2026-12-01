# Guided Practice: Ownership And Umask

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`, and `student` may use `sudo` without a password. A second user, `vega-150`, exists. The file `~/flight/route.txt` has the mode `644`.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
cd ~/flight
```

## Things to try

1. Change the owner of `route.txt` with `sudo chown vega-150 route.txt`, then give it back with `sudo chown student route.txt`.
2. Create the group `pilots-150`, add `student` and `vega-150` with `sudo usermod -aG`, and compare `id` with `id -nG student`.
3. Start a new login with `sudo -iu student`, and change the group of `route.txt` with `chgrp`.
4. Read the umask with `umask`, create a file and a folder, and compare their modes with `umask 0022` and `umask 0077`.
5. Build `/srv/flight-plans-150` with `sudo mkdir`, `sudo chown root:pilots-150` and `sudo chmod 2770`, and create a file in it.

## Clean up

Remove the folder and the group:

```sh
sudo rm -r /srv/flight-plans-150
sudo gpasswd -d vega-150 pilots-150
sudo gpasswd -d student pilots-150
sudo groupdel pilots-150
```

Leave `bash` with `exit`. The playground is removed when you finish the module.
