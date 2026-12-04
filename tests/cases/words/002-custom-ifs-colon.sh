# non-whitespace IFS keeps empty fields, except a trailing one
IFS=:
for v in 'a:b' ':a' 'a::b' 'a:' 'a::' ':' ''; do
  set -- $v
  printf '%s=%d' "$v" $#
  printf ' <%s>' "$@"
  echo
done
