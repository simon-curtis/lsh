# a script that reassigns stdin from a here-document
exec <<EOF
alpha
beta
EOF
read -r first
echo "$first"
exec cat
