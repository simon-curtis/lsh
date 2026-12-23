# needs: symlinks, symlink-parents
base=$(pwd -P)
mkdir -p real/sub
ln -s real/sub link
short() { while read -r path; do echo "${path#"$base"}"; done; }
cd -P link/.. && pwd | short
cd "$base/link"
PWD=/ "$BASH" -c pwd | short
cd "$base"
cd missing/.. 2>&1 | sed "s/.*line [0-9]*: //"
