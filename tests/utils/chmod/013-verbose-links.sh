# needs: symlinks
exec 2>&1
mkdir d
touch f d/x
chmod 644 f d/x
ln -s f link
ln -s nowhere dangling
ln -s ../f d/link
ln -s nowhere d/dangling
for options in -v -c -f -vf; do
    echo "$options:"
    chmod $options 644 link dangling
    echo "rc=$?"
done
chmod -Rv u+r d | grep -v "mode of 'd'" | sort
chmod -Rc u+r d
echo "rc=$?"
