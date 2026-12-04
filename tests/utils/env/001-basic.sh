env -i A=1 B=2
env -i A=1 B=2 C=3 | sort
FOO=bar env | grep '^FOO='
env -i
echo "rc=$?"
env -u HOME | grep -c '^HOME='
env -i X=y sh -c 'echo $X'
env -i PATH="$PATH" Z=1 printenv Z
