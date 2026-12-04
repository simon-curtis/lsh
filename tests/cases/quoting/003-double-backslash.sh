# backslash in double quotes only escapes $ ` " \ and newline
printf '%s\n' "a\$b \`c\` \"d\" e\\f"
printf '%s\n' "g\h \n \t \* \' \!"
printf '%s\n' "line\
joined"
