# the x suffix idiom keeps trailing newlines
x=$(printf 'a\n\n'; echo x)
x=${x%x}
echo ${#x}
printf '%s|' "$x"
