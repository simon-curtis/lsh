# escape sequences in strings and in -v values
awk 'BEGIN{print "tab:\there", "nl:\\n", "quote:\"", "slash:\/", "octal:\101\102"}'
awk 'BEGIN{printf "a\tb\n"}' | cat -A
awk 'BEGIN{s = "back\\slash"; print s, length(s)}'
awk -v x='1\n2' 'BEGIN{print x}'
awk 'BEGIN{print "\x41\x42"}'
