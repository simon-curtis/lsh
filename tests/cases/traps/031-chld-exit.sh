trap 'echo "exit $?"' EXIT
trap 'echo chld; exit 9' CHLD
/bin/true; echo unreached
