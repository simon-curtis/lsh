# eval adds one more round of quote removal
a='"x  y"'
printf '<%s>\n' $a
eval printf "'<%s>\n'" $a
v='$HOME'
eval "[ \"$v\" = \"\$HOME\" ] && echo expanded"
q="it's"
eval "echo '${q//\'/\'\\\'\'}'"
