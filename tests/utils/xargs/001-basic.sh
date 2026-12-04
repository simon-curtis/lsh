printf 'a b c\nd e\n' | xargs
printf 'a b c\nd e\n' | xargs echo X
printf '' | xargs echo X
printf '' | xargs -r echo X
echo "rc=$?"
