# Fix The Permissions Of A Script And A Secret

A launch script in `~/perms-150-010-02-01` does not run, and its secrets can be read by every user on the server.

1. Make `launch.sh` runnable by everybody, and writable only by its owner.
2. Make `secrets.env` readable and writable by its owner only, with no permissions for anybody else.
3. Make the folder `keys` usable by its owner only, with no permissions for anybody else.

You are done when `astrona submit --watch` shows every check passing. Do not change the content of the files.
