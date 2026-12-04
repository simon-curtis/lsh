# sort -n -r -u -k -t
printf '10\n9\n100\n9\n' > f
sort f; echo --
sort -n f; echo --
sort -rn f; echo --
sort -u f; echo --
printf 'b:2\na:10\nc:1\n' > g
sort -t : -k 2 -n g; echo --
sort -t: -k1,1r g
sort -c g 2>/dev/null; echo $?
