env -u SHELL "$BASH" -c '[ -n "$SHELL" ] && echo set; export -p | grep -c " SHELL="'
SHELL=/bin/custom "$BASH" -c 'echo "$SHELL"'
