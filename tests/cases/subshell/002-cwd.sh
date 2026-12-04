# cd in ( ) does not escape
mkdir -p a/b
( cd a/b && echo "${PWD##*/}" )
[ -d a ] && echo still-top
( cd a; touch here )
ls a
