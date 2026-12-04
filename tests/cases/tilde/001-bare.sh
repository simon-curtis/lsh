# ~ and ~/path expand to HOME
[ ~ = "$HOME" ] && echo same
[ ~/x = "$HOME/x" ] && echo sub
echo ~ | grep -c /
for p in ~ ~/a; do echo "${p#"$HOME"}."; done
