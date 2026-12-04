printf 'a\nb' | tail -n 1; echo
printf 'a\nb' | tail -n 2; echo
printf 'a\nb\n' | tail -n 0
printf '' | tail -n 3
echo end
