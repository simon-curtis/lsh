# splitting and joining on a delimiter
split() { local IFS=$2; set -f; PARTS=($1); set +f; }
join_by() { local d=$1 out=$2; shift 2; for p; do out+="$d$p"; done; echo "$out"; }
split 'a:*:c d' :
echo ${#PARTS[@]}
printf '<%s>\n' "${PARTS[@]}"
join_by ' -> ' "${PARTS[@]}"
join_by , one
