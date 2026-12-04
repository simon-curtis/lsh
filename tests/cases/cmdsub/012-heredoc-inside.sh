# a here-document inside $()
name=n
x=$(cat <<EOF
hello $name
(paren) "quote'
EOF
)
echo "$x"
