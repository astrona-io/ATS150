# Summary

The first ten characters of `ls -l` are the mode. The first one is the type: `-` for a file and `d` for a folder. Then come three sets of `r`, `w` and `x`: for the owner (`u`), for the group (`g`) and for others (`o`). Linux checks only the one set that matches you.

On a file, `r` reads, `w` changes the content and `x` runs it. On a folder, `r` lists the names, `w` creates and deletes entries and `x` lets you enter the folder and reach the files in it.

`chmod` changes the mode. The symbolic form changes single bits: `chmod u+x`, `chmod go-r`, `chmod u+w,go+r`. The numeric form sets every bit with three digits, where `r` is 4, `w` is 2 and `x` is 1.

- `755`: scripts and shared folders.
- `644`: normal files.
- `700`: private folders.
- `600`: private files such as keys and tokens.
- `stat -c '%a %A %n' <file>`: check the mode as a number and as a string.

<!-- astrona:playground:destroy -->
