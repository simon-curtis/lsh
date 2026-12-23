# ${ command; } runs in the shell itself and gives what the command prints
count=1
echo "a${ count=2; echo b; echo; }c $count"
printf '<%s>' ${ printf 'a b\n\n'; } "${ printf 'a b\n\n'; }"; echo
echo ${ local inner=5; echo "$inner"; } "[$inner]"
echo ${ return 3; echo no; }; result=${ return 3; }; echo "status $?"
set -- one two
echo ${ echo $# "$1"; set -- three; } "$1"; echo "$1"
f() { result=${ echo "$1" "${FUNCNAME[*]}"; }; echo "$result"; return 4; echo no; }
f four; echo "status $?"
for item in 1 2 3; do echo ${ echo "$item"; break; }; done
echo "${ echo "outer \"${ echo nested; }\""; }"
echo ${ if true; then echo if; fi; } ${ { echo brace; }; } ${	echo tab; } ${
echo newline
}
echo $(( ${ echo 3; } + 1 )) ${unset_name:-${ echo default; }}
cat <<END
here ${ echo document; }
END
large=${ for number in {1..3000}; do echo 0123456789; done; }; echo ${#large}
echo ${ echo piped | cat; }
( set -e; result=${ false; echo "goes on"; }; echo "$result"; result=${ false; }; echo no )
echo "ends $?"
( echo ${ exit 5; }; echo no ); echo "exits $?"
declare -f f
