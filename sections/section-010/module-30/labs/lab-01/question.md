# Share A Folder With A Group

Two users, `student` and `vega-150`, must share files on this server. The request is in `~/shared-150-010-03-01/share-request.txt`. Your own user, `student`, may use `sudo`.

1. Create the group `crew-150` with the members `student` and `vega-150`.
2. Create the folder `/srv/crew-150`, owned by `root` and the group `crew-150`. Members of the group may do everything in it, nobody else may do anything, and every new file in it belongs to `crew-150`.
3. Make every new `bash` shell of `student` start with the umask `0007`.
4. As `student`, create `/srv/crew-150/manifest.txt` with the line `Fuel 1500`, so that the group may read and change it and nobody else may read it.

You are done when `astrona submit --watch` shows every check passing. Do not change the primary group of `student` or `vega-150`.
