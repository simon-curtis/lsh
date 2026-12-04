# shopt -q -s -u report and change options
shopt -q nullglob; echo $?
shopt -s nullglob; shopt -q nullglob; echo $?
shopt -u nullglob; shopt -q nullglob; echo $?
shopt -s no_such_option 2>/dev/null; echo $?
shopt nullglob | tr -s ' \t' ' '
