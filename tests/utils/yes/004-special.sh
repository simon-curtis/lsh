yes '%s' | head -n 2
yes '\n' | head -n 2
yes $'tab\there' | head -n 1 | od -c | head -1
