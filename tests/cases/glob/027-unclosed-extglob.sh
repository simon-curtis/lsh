# an extended glob that is never closed is ordinary text after a star
shopt -s extglob
pattern='*(a'
for value in abc '*(a' 'x(a' xa; do
  [[ $value == $pattern ]]; echo "$value $?"
  [[ $value == x$pattern ]]; echo "x $value $?"
done
echo "${value/$pattern/-}"
