# declare -f prints these functions as bash does, and the printed text defines them again
f01_echo() { echo hello world; }
f02_list() { a; b; c; }
f03_assign() { x=1 y=2; z=$x cmd arg; PATH=/bin:$PATH env; }
f04_arrays() { a=(); b=(1 2 3); c=([k]=v [x y]=z "q r"); d[2]=3; e+=(more); f+=x; }
f05_decls() { local a b c=1; declare -a arr=(1 2 [5]=x "y z"); declare -A m=([a]=1 [b]=2); readonly r=1; typeset t; export E=1; local -; }
f06_background() { a & b & c; d; e &
f
}
f07_empty_true() { :; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
