printf 'xy\n' | rev -
printf 'xy\n' > f
printf 'pq\n' | rev f - f
