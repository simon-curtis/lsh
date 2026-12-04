# unset a key and test for presence
declare -A m=([x]=1 [y]= )
unset 'm[x]'
echo ${#m[@]}
[[ -v m[x] ]] || echo x-gone
[[ -v m[y] ]] && echo y-present
[ "${m[y]+set}" ] && echo y-set
k='y'; unset "m[$k]"; echo ${#m[@]}
