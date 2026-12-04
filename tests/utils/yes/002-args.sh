yes -- -n | head -n 2
yes a '' b | head -n 2 | od -c
yes "$(printf 'x%.0s' $(seq 1 100))" | head -n 1000 | wc -c
yes 'multi
line' | head -n 4
