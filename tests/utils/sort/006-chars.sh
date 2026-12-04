printf 'xab 2\nyaa 1\nzac 3\n' > f
sort -k1.2 f
sort -k1.3,1.3 f
sort -k1.2,1.2 -k2,2nr f
printf '  b\n a\nc\n' > g
sort g
sort -b g
sort -k1b,1 g
