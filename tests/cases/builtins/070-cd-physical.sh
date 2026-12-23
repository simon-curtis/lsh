# needs: symlinks
base=$(pwd -P)
mkdir -p real/sub other
ln -s real/sub link
short() { while read -r path; do echo "${path#"$base"}"; done; }
cd link
pwd | short
pwd -P | short
pwd -PL | short
cd .. && pwd | short
cd -P link && pwd | short
echo "$OLDPWD" | short
cd "$base" && cd -P link/.. && pwd | short
cd "$base" && cd -L link/.. && pwd | short
set -P
echo "$-" | tr -cd P
echo
cd link && pwd | short
cd "$base"
CDPATH=. cd link | short
set +P
cd link
"$BASH" -c 'pwd; pwd -P' | short
PWD=/ "$BASH" -c pwd | short
cd "$base"
{
    cd one two; echo "$?"
    cd ''; echo "$?"
    cd missing/..; echo "$?"
    cd -; echo "$?"
    HOME= ; cd; echo "$?"
    cd "$base"; readonly OLDPWD; cd real; echo "$?"; pwd
} 2>&1 | sed "s/.*line [0-9]*: //; s,$base,," 
