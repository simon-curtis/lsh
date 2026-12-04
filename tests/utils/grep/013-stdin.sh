printf 'x\ny\n' | grep y
printf 'x\ny\n' | grep -H y
printf 'x\ny\n' | grep --label=in -H y
printf 'x\ny\n' | grep -c . - 
printf 'no newline' | grep new
