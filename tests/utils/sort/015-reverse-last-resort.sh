printf 'a 1\nb 1\nc 2\n' > f
sort -k2,2n -r f
sort -k2,2nr f
sort -r -k2,2n -k1,1 f
