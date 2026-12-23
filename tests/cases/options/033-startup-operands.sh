# what follows the options: a script, the arguments of -s, or nothing
name=${BASH##*/}
name=${name%.exe}
check() {
    echo "== $*"
    "$BASH" "$@" 2>&1 < /dev/null | sed "s|$BASH|SHELL|g; s|$name:|SHELL:|g; s|$name \[|SHELL [|"
    echo "status ${PIPESTATUS[0]}"
}
printf '%s\n' 'echo "$0 [$#][$*]"' 'case $- in *e*) echo errexit;; esac' > script
mkdir dir found
echo 'echo "found $0 $*"' > found/onpath
echo 'echo wrong' > found/script
printf '\177ELF\0\0\n' > elf
printf 'one\0two\n' > zero
printf 'echo text\nexit\n\0' > later
PATH=$PWD/found:$PATH
check script -e -- --bogus
check -- script -x
check - script -x
check -e script +e
check -- -- script
check - -c 'echo ran'
check -x ''
check ''
check missing one
check ./onpath
check onpath one
check dir
check dir/missing
check elf
check zero
check later
check -- -
input() { printf '%s\n' 'echo "[$#][$*]"' 'case $- in *e*) echo errexit;; esac' | "$BASH" "$@"; echo "status $?"; }
input
input -
input --
input +
input -s one two
input +s one
input -s -- -e two
input -s - -e
input -es script
input +es script
input +i
"$BASH" -i +i -c 'case $- in *i*) echo interactive;; *) echo not;; esac'
