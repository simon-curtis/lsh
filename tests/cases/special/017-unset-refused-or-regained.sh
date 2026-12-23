# BASH_SOURCE and BASH_LINENO refuse unset, and PIPESTATUS, _ and OPTIND keep their meaning
f() {
  unset BASH_SOURCE; echo "$?"
  unset BASH_LINENO; echo "$?"
  unset 'BASH_LINENO[0]'; echo "$?"
  echo "${BASH_SOURCE##*/} $BASH_LINENO"
}
f
BASH_LINENO=9
f
unset BASH_SOURCE RANDOM
echo "$? [$RANDOM]"
true &
wait -p BASH_LINENO $!
echo "$?"
FUNCNAME=q
name() { echo "$FUNCNAME"; }
name
FUNCNAME=q name
unset PIPESTATUS
false | true | false
echo "${PIPESTATUS[@]}"
unset _
echo one two
echo "$_"
getopts ab option -ab; echo "$option"
unset OPTIND
getopts ab option -ab; echo "$option"
getopts ab option -ab; echo "$option"
readonly_names="PPID UID EUID BASH_VERSINFO"
for name in $readonly_names; do unset "$name"; echo "$?"; done
