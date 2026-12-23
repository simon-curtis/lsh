shopt -s extdebug; echo "$-"
trap '[[ $BASH_COMMAND != *skip* ]]' DEBUG
echo skip; echo "s$?"
for i in skip; do echo $i; done
case skip in *) echo c;; esac; echo $?
((skip=1)); echo "$? $skip"
f() { echo skip this; echo that; }; f
x=skip; echo "$? [$x]"
g() { trap 'case $BASH_COMMAND in *stop*) (exit 2);; esac' DEBUG; echo a; echo stop; echo b; }
g; echo "r$?"
