# Create A User Who May Use Sudo

A new operator needs an account on this server. The request is in `~/users-150-010-01-01/access-request.txt`. Your own user, `student`, may use `sudo`.

1. Create the user `orion-150` with the home folder `/home/orion-150` and the login shell `/bin/bash`.
2. Give `orion-150` a password.
3. Allow `orion-150` to run commands as `root` with `sudo`.
4. Save the user ID of `orion-150`, the number alone, to `uid.txt` in `~/users-150-010-01-01`.

You are done when `astrona submit --watch` shows every check passing. Do not change the account `student` or the rules in `/etc/sudoers`.
