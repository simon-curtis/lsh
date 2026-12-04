printf 'b 2 x\na 10 y\nc 1 z\na 2 w\n' > f
sort -k2 f
sort -k2n f
sort -k2,2n f
sort -k1,1 -k2,2nr f
sort -k3 f
sort -k2n -r f
