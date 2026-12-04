# cut by field and character
printf 'a:b:c\nd:e:f\nnodelim\n' > f
cut -d: -f2 f; echo --
cut -d : -f 1,3 f; echo --
cut -d: -f2- -s f; echo --
cut -c1-3 f; echo --
cut -c 3- f
