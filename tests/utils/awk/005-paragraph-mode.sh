# RS="" reads paragraphs separated by blank lines, and newlines separate fields
printf '\n\nname: ann\nage: 30\n\n\n\nname: bob\nage: 41\n\n' > f
awk 'BEGIN{RS=""} {print NR, NF, $2, $4}' f
awk 'BEGIN{RS=""; FS=":"} {print NR "|" $1 "|" $2 "|" $3}' f
awk 'BEGIN{RS=""} {n++} END{print n}' f
printf 'a\nb\n\nc\n' | awk 'BEGIN{RS=""} {print "<" $0 ">"}'
