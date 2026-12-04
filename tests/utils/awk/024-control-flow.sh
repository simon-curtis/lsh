# if, else, while, do, for, break, continue and switch
awk 'BEGIN{for (i = 0; i < 5; i++) { if (i == 1) continue; if (i == 4) break; printf "%d ", i }; print ""}'
awk 'BEGIN{i = 0; while (i < 3) print i++; do print "do", i; while (i < 3)}'
awk 'BEGIN{x = 5; if (x > 3) print "big"; else print "small"; if (x < 3) print "no"; else if (x == 5) print "five"}'
awk 'BEGIN{for (;;) { n++; if (n > 3) break }; print n}'
awk 'BEGIN{for (i = 0; i < 3; i++)
  for (j = 0; j < 3; j++) { if (j == i) continue; printf "%d%d ", i, j }
print ""}'
awk 'BEGIN{
  for (i = 1; i <= 4; i++) {
    switch (i) {
    case 1: print "one"; break
    case 2:
    case 3: print "two or three"; break
    default: print "other"
    }
  }
  switch ("abc") { case /b/: print "regex case" }
}'
awk 'BEGIN { if (1)
print "newline after condition"
else
print "never"
}'
awk 'BEGIN{x = 3; while (x--) ; print x}'
