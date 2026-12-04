printf 'x:3:c\ny:1:a\nz:2:b\nw:1:d\n' > f
sort -t: -k2 f
sort -t: -k2,2 f
sort -t : -k3,3r f
sort -t: -k2,2n -k1,1 f
sort -t: -s -k2,2n f
