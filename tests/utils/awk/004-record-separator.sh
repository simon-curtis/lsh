# RS as one character, and RS changed in BEGIN
printf 'a;b;c;' | awk 'BEGIN{RS=";"} {print NR": "$0}'
printf 'a;b;c' | awk -v RS=';' '{print NR": "$0}'
printf 'one two\nthree' | awk -v RS=' ' '{print "[" $0 "]"}'
printf 'x\ny\n' | awk 'END{print NR}'
printf 'no newline' | awk '{print $2}'
