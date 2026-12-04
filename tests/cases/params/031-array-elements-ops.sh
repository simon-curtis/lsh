# operators apply to each array element
a=(foo.c bar.c baz.h)
echo "${a[@]%.c}"
echo "${a[@]#ba}"
echo "${a[@]/a/A}"
echo "${a[@]^}"
printf '<%s>\n' "${a[@]/%/.o}"
