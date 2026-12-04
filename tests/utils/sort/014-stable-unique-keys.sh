printf 'a 1\nb 1\na 2\nc 1\n' > f
sort -k2,2 -u f
sort -s -k2,2 f
sort -k2,2 f
sort -u -k1,1 f
