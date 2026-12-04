# single quotes delay expansion, double quotes expand now
v=first
trap "echo now=$v" EXIT
v=second
( trap 'echo later=$v' EXIT; v=third )
v=last
