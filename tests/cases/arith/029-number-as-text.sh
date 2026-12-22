# a variable that arithmetic wrote reads as text everywhere a scalar does
n=1; ((n = 41, n++))
echo "$n ${n} ${#n} ${n:0:1} ${n/4/x} ${n[0]} ${n[@]} ${!n[@]} ${n[1]-none}"
declare -p n
[[ $n == 42 && -v n && -v n[0] ]] && echo tested
n+=7; echo "$n"
((n -= 420)); n[2]=z; echo "${n[@]}"; declare -p n
m=0; ((m = -5)); declare -a m; declare -p m
k=0; ((k--)); k+=(more); declare -p k
u=0; ((u += 3)); export u; bash -c 'echo "$u"' 2>/dev/null || true
w=0; ((w = 8)); unset w; echo "${w-unset} $((w + 1))"
f() { local v=1; ((v += 9)); echo "$v"; ( ((v++)); echo "$v" ); echo "$v"; }
f
declare -n ref=target; target=1; ((ref += 4, ref++)); echo "$target"
readonly fixed=3; ((fixed++)); echo "$fixed"
a=(5 6); ((a++, a[1] += 2)); echo "${a[@]}"
declare -A map=([0]=1); ((map++)); echo "${map[0]}"
set -a; late=1; ((late = 77)); set +a; printenv late
p=007; echo "$p $((p))"; ((p++)); echo "$p"
s=' 12 '; echo $((s + 1)) "[$s]"
e='n0 + 1'; n0=4; echo $((e * 2))
i=5; i=$((i++ + ++i)); echo "$i"
q=1; ((q += (q = 5))); echo "$q"
false | true | false; echo "${PIPESTATUS[@]}"; true; echo "${PIPESTATUS[@]}"; (exit 3); echo "${PIPESTATUS[@]}"
PATH=/none; hash -r; ((PATH = 1)); echo "$PATH"
