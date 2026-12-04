# dynamic scoping, local shadows and unset behaviour
v=global
show() { echo "$1: ${v-<unset>}"; }
a() {
    local v=a
    show in-a
    b
    show after-b
}
b() { v=modified-by-b; }
a
show top

c() { local v; show declared; v=set; show assigned; }
c
d() { local v=d; unset v; show unset-local; v=again; show reassigned; }
d
show top-after-d
e() { unset v; show unset-global; }
f() { local v=f; e; show f-after; }
f
show top-after-f

g() { declare w=inner; declare -g z=made-global; }
g
echo "${w-nope} $z"
h() {
    local -i n=5
    n+=3
    local -r k=const
    local arr=(1 2 3) IFS=-
    echo "$n ${arr[*]} $k"
}
h
printf '%s ' ${v} a-b; echo
count() { local -n ref=$1; ref=$(( ref + 1 )); }
total=10
count total; count total
echo "total=$total"
fill() { local -n out=$1; out=(x y "z z"); }
fill result
echo "${#result[@]} ${result[2]}"
