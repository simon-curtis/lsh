printf 'x\0y\0' | tac -s '' 2>/dev/null | od -c | head -1
printf 'a\0b\0c\0' | tac -s "$(printf '\001')" | od -c | head -1
