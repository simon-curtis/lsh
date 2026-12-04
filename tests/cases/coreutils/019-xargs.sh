# xargs -n -I -0 -r
printf 'a b\nc\n' | xargs echo
printf 'a b c' | xargs -n 2 echo
printf 'x\ny z\n' | xargs -I{} echo '<{}>'
printf 'p q\0r\0' | xargs -0 -n 1 echo got
printf '' | xargs -r echo never
echo /dev/null | xargs grep -q zz; echo $?
