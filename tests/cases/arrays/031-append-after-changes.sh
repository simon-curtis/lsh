# appending finds the end after elements are unset, set past the end, or replaced
w=(a b c); w+=(d); unset 'w[1]'; w[10]=x; w+=(y); echo "${!w[@]} | ${w[@]}"
w=([5]=p); w+=(q); w[-1]=Q; echo "${!w[@]} | ${w[@]}"
v=s; v+=(t); v[0]=S; v+=(u); echo "${!v[@]} | ${v[@]}"
unset 'v[2]'; v+=(z); echo "${!v[@]} | ${v[@]}"
mapfile -t m < <(printf '%s\n' 1 2 3); m+=(4); echo "${!m[@]} | ${m[@]}"
read -ra r <<< "x y"; r+=(z); echo "${!r[@]} | ${r[@]}"
a=(1 2 3); a=([0]=k); a+=(l); echo "${!a[@]} | ${a[@]}"
(( n[3] = 7 )); n+=(8); echo "${!n[@]} | ${n[@]}"
declare -a e; e+=(one); e[-1]+=X; echo "${!e[@]} | ${e[@]}"
f() { local -a l=(1 2); l+=(3); echo "${!l[@]}"; }; f
x=(a b); x=y; x+=(c); echo "${!x[@]} | ${x[@]}"
