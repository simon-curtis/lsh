# needs: symlinks
echo some words > real.txt
mkdir -p dir/sub
ln -s real.txt link
ln -s dir/sub folder
ln -s a/name/that/leads/nowhere dangling
ln -s /tmp away
stat -c '%s %N' link folder dangling away | sed "s/'//g"
stat -L -c %s link
for name in link folder dangling away; do
    ls -ld "$name" | awk '{ print $5, $NF }'
done
find . -type l -printf '%s %l\n' | sort
find . -type l -size -9c | sort
[ -s link ] && echo filled
[ -s dangling ] || echo nothing
