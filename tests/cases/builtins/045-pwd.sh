# pwd follows cd
mkdir -p x/y
cd x/./y/../y
p=$(pwd)
echo "${p#"$HOME"}"
[ "$(pwd -P)" -ef . ] && echo physical
d=$(cd - ); echo "${d#"$HOME"}"
cd "" 2>/dev/null; echo "${PWD#"$HOME"}"
