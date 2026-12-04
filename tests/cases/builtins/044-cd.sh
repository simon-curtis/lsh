# cd with relative paths, cd - and OLDPWD
mkdir -p a/b c
cd a/b; echo "${PWD#"$HOME"}"
cd ..; echo "${PWD#"$HOME"}"
cd ../c; echo "${OLDPWD#"$HOME"} ${PWD#"$HOME"}"
cd - > /dev/null; echo "${PWD#"$HOME"}"
cd; [ "$PWD" = "$HOME" ] && echo home
cd nothing 2>/dev/null; echo $?
touch file; cd file 2>/dev/null; echo $?
