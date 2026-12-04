yes | head -c 1000000 | tr -d '\n' | wc -c
yes abc | head -n 100000 | sort -u
