for i in 1 2 3 4 5; do mktemp -p .; done | sort -u | wc -l
ls | wc -l
