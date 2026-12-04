# split URLs into parts with regex and expansion
re='^([a-z]+)://(([^@/]+)@)?([^:/?#]+)(:([0-9]+))?(/[^?#]*)?(\?([^#]*))?(#(.*))?$'
declare -A default_port=([http]=80 [https]=443 [ssh]=22)
while IFS= read -r url; do
    if [[ ! $url =~ $re ]]; then
        echo "invalid: $url"
        continue
    fi
    scheme=${BASH_REMATCH[1]}
    user=${BASH_REMATCH[3]}
    host=${BASH_REMATCH[4]}
    port=${BASH_REMATCH[6]:-${default_port[$scheme]:-?}}
    path=${BASH_REMATCH[7]:-/}
    query=${BASH_REMATCH[9]}
    frag=${BASH_REMATCH[11]}
    echo "$scheme host=$host port=$port path=$path${user:+ user=$user}${frag:+ frag=$frag}"
    if [ -n "$query" ]; then
        IFS='&' read -ra pairs <<< "$query"
        for p in "${pairs[@]}"; do
            k=${p%%=*}
            v=
            [[ $p == *=* ]] && v=${p#*=}
            v=${v//+/ }
            v=${v//%/\\x}
            printf '    %s => [%b]\n' "$k" "$v"
        done
    fi
done <<'EOF'
http://example.test
https://bob:pw@api.example.test:8443/v1/items?q=a+b%21&flag&x=1#top
ssh://git@host.test/repo.git
ftp://files.test/pub/
not a url
http:///nohost
EOF
echo "${#BASH_REMATCH[@]}"
