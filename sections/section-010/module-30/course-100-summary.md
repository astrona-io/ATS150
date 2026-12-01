# Summary

Every file has one owner and one group. `sudo chown <user> <file>` changes the owner, and only `root` may do that. `chgrp <group> <file>` changes the group; the owner may do it without `sudo` for any group the owner belongs to. `chown <user>:<group>` changes both.

`groupadd` creates a group and `usermod -aG` adds members. A process gets its groups when the login starts, so a new member must log in again. `id` shows the groups of the running shell, and `id -nG <user>` shows the groups in the files. `gpasswd -d` removes a member, and `groupdel` removes the group.

The umask removes bits from the mode a program asks for: `666` for files and `777` for folders. On Ubuntu, a normal user gets `0002` at login, which gives `664` and `775`, and `root` gets `0022`. `umask <value>` changes it for one shell, and a line in `~/.bashrc` changes it for every new `bash`. The umask never changes files that already exist.

A shared folder needs a group, the mode `2770` and a umask that leaves `rw` for the group. The setgid bit, the `2`, gives every new file in the folder the folder's group. The other special bits are the sticky bit, `1`, which lets only the owner delete a file in a folder such as `/tmp`, and setuid, `4`, which runs a program as its owner.

<!-- astrona:playground:destroy -->
