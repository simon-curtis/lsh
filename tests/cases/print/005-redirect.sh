# declare -f prints these functions as bash does, and the printed text defines them again
f01_basic() { cat < in > out; echo hi >&2; echo >> log 2>> err; cmd >| x; exec 3<> file; }
f02_dups() { cat <&3 0<&4 5>&1 2>&- >&- <&-; echo >&$fd 2>&3- {v}<&0; exec {fd}> f; exec {fd}>&-; }
f03_both() { cmd &> log; cmd &>> log; cat <<< "str"; cat <<< $x; }
f04_heredoc() { cat <<EOF
hello $x \$y $(z) \q
EOF
}
f05_heredoc_quoted() { cat <<'END' > out
raw $x `y` \z
END
cat <<-"X"
	tabbed
	X
}
f06_heredoc_pipe() { cat <<EOF | grep x && echo
x
EOF
cat <<A <<B
a
A
b
B
}
f07_heredoc_if() { if a; then cat <<EOF
x
EOF
fi; { cat <<EOF
y
EOF
}; }
f08_heredoc_loop() { while read l; do echo $l; done <<EOF
1
2
EOF
echo done; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
