# %b expands escapes in the argument
printf '%b|\n' 'a\tb' 'c\nd' '\0101'
printf '%b' 'one\ctwo' three
echo
printf '[%-6b]\n' 'x\ty'
