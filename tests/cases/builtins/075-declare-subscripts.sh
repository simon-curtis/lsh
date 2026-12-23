{
    declare 'items[-1]=3'
    echo "status $?"
    declare -A map=([key]=1)
    declare 'map[]=3'
    echo "status $?"
    empty=
    declare "map[$empty]=3" 'fresh[]=1'
    echo "status $?"
    declare -a map=1
    echo "status $?"
    (list=([$empty]=4); echo unreached)
    echo "status $?"
    declare -n part='map[key]'
    part[inner]=2
    echo unreached
} 2>&1 | sed 's/.*line [0-9]*: //'
