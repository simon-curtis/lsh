# the longest match wins in every function that takes a regex
echo foobar | awk '{ sub(/foo|foobar/, "X"); print }'
echo foobar | awk '{ match($0, /o|oob/); print RSTART, RLENGTH }'
echo a1ab2b | awk -F'a|ab' '{ print NF, $3 }'
echo xabab | awk '{ print gensub(/(a|ab)$/, "[\\1]", "g") }'
echo 'a b' | awk '{ n = split("1ab2a3", parts, /a|ab/); print n, parts[2], parts[3] }'
