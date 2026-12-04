printf 'a b c\nd e\n' | xargs -L 1 echo X
printf 'a b \nc\nd e\n' | xargs -L 1 echo X
printf 'a\n\nb\n' | xargs -L 1 echo X
