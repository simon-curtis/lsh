# any quoting in the delimiter disables expansion
n=x
cat <<'EOF'
$n $(echo no) \$ \\ `no`
EOF
cat <<"END"
$n
END
cat <<\STOP
$n \
STOP
cat <<E"O"F
$n
EOF
