# statements split by semicolons and newlines, comments and line continuation
awk 'BEGIN { x = 1 ; y = 2 ; print x + y }'
awk '
# a comment
BEGIN {
    total = 0   # trailing comment
    for (i = 1;
         i <= 3;
         i++)
        total += i
    print total
}

END { }
' /dev/null
awk 'BEGIN { s = "a" \
  "b"; print s }'
awk 'BEGIN{a=1;;;b=2;print a,b}'
awk 'BEGIN {
  if (1 &&
      2) print "and continues"
  x = 1 ||
      0
  print x
}'
printf 'a\n' | awk '{ print } ; { print "second" }'
