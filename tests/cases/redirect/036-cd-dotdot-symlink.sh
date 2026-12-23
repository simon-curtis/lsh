# needs: symlinks
# cd takes .. after a symbolic link as text, so it returns to the directory that holds the link
mkdir -p real/sub
ln -s real/sub link
cd link/.. && [ "$PWD" = "$OLDPWD" ] && echo cd-is-logical
cd link && cd .. && [ -d real ] && echo back
