# all trailing newlines are removed, others stay
x=$(printf '\n\na\n\nb\n\n\n')
printf '[%s]\n' "$x"
echo ${#x}
y=$(printf 'k  \n'); echo "[$y]"
