# regex features: classes, intervals, anchors, alternation, dynamic regexes, escapes and IGNORECASE
printf 'abc\nABC\na1c\naaa\n{x}\na.c\n' > f
awk '/^[[:upper:]]+$/' f
awk '/[[:digit:]]/' f
awk '/^a{3}$/' f
awk '/b|1/' f
awk '/\{x\}/' f
awk '/a\.c/' f
awk '$0 ~ "^a.c$"' f
awk 'BEGIN{re = "^A"} $0 ~ re' f
awk '/[^a-z]/' f | head -n 2
awk 'BEGIN{IGNORECASE = 1} /abc/' f
awk 'BEGIN{print ("a/b" ~ /a\/b/), ("tab\there" ~ /\t/), ("x+y" ~ /x\+y/), ("word" ~ /\yword\y/)}'
awk 'BEGIN{print ("ab" ~ /(ab)+$/), ("" ~ //), ("x" ~ "")}'
awk 'BEGIN{s = "a.b"; n = split(s, p, "."); print n; print ("aXb" ~ "a.b")}'
