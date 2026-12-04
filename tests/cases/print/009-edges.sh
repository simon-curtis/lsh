# declare -f prints these functions as bash does, and the printed text defines them again
f01_subshell_redirected() ( a ) > x
f02_dup_words() { cmd >&file; cmd 2>&file; cmd <&$fd; cmd 3<&$fd-; cmd >& out; }
f03_continued() { echo "a\
b" long \
  args; }
f04_heredoc_case() { case $x in a) cat <<EOF
in arm
EOF
;; b) :;; esac; }
f05_heredoc_background() { cat <<EOF &
bg
EOF
wait; }
f06_heredoc_group() { { cat <<EOF; } > out
grouped
EOF
}
f07_comsub_all() { x=$(select y in a; do :; done; for ((i=0;i<2;i++)); do :; done; [[ -n $a ]]; (( b++ )); coproc c { d; }; time e | f; ! g > h; until i; do j; done); }
f08_comsub_function() { x=$(g() { a; b; } > out; g); y=$(cat <<EOF | wc -l
one
EOF
); }
f09_trailing_amp() { a; b & }
f10_empty_arms() { case $x in a) ;; b) ;& c) ;;& esac; }
f11_only_redirect() { > file; < in; 2> err cmd; }
f12_negate_compound() { ! if a; then b; fi; ! [[ -n x ]]; ! (( y )); }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
