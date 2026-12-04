# unset of a local keeps it local in the same function
v=global
f() { local v=l; unset v; echo "[${v-unset}]"; v=again; }
f
echo $v
