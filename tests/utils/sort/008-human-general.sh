printf '1K\n2M\n500\n1G\n3K\n-1K\n' > f
sort -h f
printf '1e3\n2.5\nnan\nabc\n-inf\n100\n' > g
sort -g g
