# unlabel removes labels, and subshells see the labels of their parent
mkdir -p a b
printf '%s\n' 'label a a' 'label b b' '(label | wc -l | tr -d " "; cd ~a; pwd)' 'unlabel a' 'label' 'echo ~a' 'unlabel a 2>/dev/null; echo "status=$?"' 'unlabel b nothere 2>/dev/null; echo "status=$?"' 'label' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
