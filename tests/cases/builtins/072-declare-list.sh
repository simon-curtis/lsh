v1=$'a\nb'; v2='it'\''s'; v3=; v4=a=b; v5='~'; v6='a b'; v7='#a'; v9=a,b; v10='*'; v11='{'; v12='a:b@c%d+e/f'; v13='!'; v14='^'; v15='a]'; v16='"'; v17='\'
vlist=(1 'x y' $'q\nr' "it's" '$z')
declare -i vnum=3; declare -rx vfixed=4; declare -u vup=x
vshown () { return 1; }
declare | sed -n '/^v/,$p'
set | grep -A3 '^vshown'
declare -i | grep ' v'
declare -ix | grep '^declare -[a-z]* v'
declare -u; declare -xp | grep '^declare -[a-z]* v'
declare -a | grep ' v'
declare -A keys=(["a b"]=1); declare -p keys
declare -A keys=([a/b]=1); declare -p keys
declare -A keys=(['*']=1); declare -p keys
declare -A keys=([']']=1); declare -p keys
listed() { local -; local -x one=1 two; local -x; local -i num=1; local -i; local -p one num; }
listed
