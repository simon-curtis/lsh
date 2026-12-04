# the default field separator skips leading and trailing blanks and tabs
printf '   lead   and  trail   \n\tone\t\ttwo\t\n' > f
awk '{print NF ":" $1 ":" $2 ":" $NF}' f
awk '{$1 = $1; print "[" $0 "]"}' f
printf '\n   \n' | awk '{print NF}'
