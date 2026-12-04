# expand $VAR and ${VAR} references in a template without eval
subst() {
    local in=$1 out= name
    local re='^([^$]*)\$(\{([A-Za-z_]+)\}|([A-Za-z_]+))(.*)$'
    while [[ $in =~ $re ]]; do
        name=${BASH_REMATCH[3]:-${BASH_REMATCH[4]}}
        out+=${BASH_REMATCH[1]}${!name-}
        in=${BASH_REMATCH[5]}
    done
    printf '%s\n' "$out$in"
}

APP=demo
STAGE=prod
SECRET='$APP *'
cat > tpl <<'EOF'
app=$APP stage=${STAGE}
path=/srv/${APP}-$STAGE/data
nested=$SECRET
unset=[${NOPE}] [$NOPE_two]
dollar=$ 5$ $1
adjacent=$APP$STAGE ${APP}s
EOF
while IFS= read -r l; do
    subst "$l"
done < tpl

eval_one='echo "$APP-$((2*21))"'
eval "$eval_one"
var=STAGE
eval "echo \$$var \${#$var}"
eval "${APP}_count=3"
echo "$demo_count ${!demo_@}"
