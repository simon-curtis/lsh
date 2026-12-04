# .. after a symbolic link to a directory goes to the link target's parent, as the kernel resolves it
mkdir -p real/sub
echo right > real/f
echo wrong > f
ln -s real/sub link
cat link/../f
cat < link/../f
[ -f link/../f ] && echo test-sees-it
cd link/.. && [ "$PWD" = "$OLDPWD" ] && echo cd-is-logical
