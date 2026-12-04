printf 'a\nb' | sed 's/b/B/'
echo
printf 'a' | sed p
echo
printf 'a\nb' | sed -n p
echo
printf 'a\nb' | sed '$a end'
