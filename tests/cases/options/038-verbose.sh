# set -v writes each line as the shell reads it, and set -t ends the shell after one command
cat > script <<'END'
set -v
echo a; echo b

# comment
if true
then echo c
fi
eval 'echo d
echo e'
f() { echo in f
}
f
cat <<HERE
here
HERE
shopt -s expand_aliases
alias short='echo long'
short x; short
. ./other
trap 'echo bye' EXIT
set +v
echo quiet
END
printf 'echo o1\necho o2\n' > other
"$BASH" script 2>&1
"$BASH" < script 2>&1
"$BASH" -v -c 'echo one
echo two' 2>&1
printf 'echo first\nset -t\necho last\necho no\n' > script
"$BASH" script
"$BASH" < script
printf 'echo only; echo line\necho no\n' | "$BASH" -t
"$BASH" -t -c 'echo one
echo two'
