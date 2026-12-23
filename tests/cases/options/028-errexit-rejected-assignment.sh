try() {
    printf '%s\n' "$1" 'echo next line' > "$script"
    "$BASH" -e "$script" 2> /dev/null
    echo "status $?"
}
script=$(mktemp)
try 'a=(1); a[-5]=2 || echo or'
try 'readonly r=1; if r=2; then echo yes; fi'
try 'readonly r=1; ! r=2'
try 'readonly r=1; trap "echo bye" EXIT; r=2'
try 'readonly r=1; f() { r=2; echo in f; }; f || echo or'
try 'readonly r=1; eval "r=2" || echo or'
try 'readonly r=1; (r=2) || echo or'
try 'readonly r=1; x=$(r=2) || echo or'
try 'echo "${a!}"'
try 'echo $((1+)); echo same line'
try 'a=(1); a[1+]=2; echo same line'
rm -f "$script"
