# RS as a regex, with RT holding the text that ended each record
printf 'one--two---three-x' | awk 'BEGIN{RS="-+"} {print NR, $0, "[" RT "]"}'
printf 'a1b22c' | awk 'BEGIN{RS="[0-9]+"} {print $0 ":" RT}'
printf 'line1\r\nline2\r\n' | awk 'BEGIN{RS="\r?\n"} {print $0 "|"}'
