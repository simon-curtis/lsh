# assigning NF, fields past the end and $0, and OFS rebuilding the record
echo 'a b c d' | awk '{NF = 2; print; print NF}'
echo 'a b' | awk '{NF = 4; print; $0 = $0; print NF}' | cat -A
echo 'a b' | awk '{$5 = "e"; print; print NF}'
echo 'a b c' | awk -v OFS=, '{print; $1 = $1; print; $2 = ""; print; print NF}'
echo 'a b c' | awk '{$0 = "x y"; print $2, NF}'
echo 'a b c' | awk '{$2 = "B"; print $0; print length($0)}'
echo '  a   b  ' | awk '{$3 = "c"; print "[" $0 "]"}'
echo 'a b c' | awk '{OFS = "-"; print; $1 = $1; print}'
