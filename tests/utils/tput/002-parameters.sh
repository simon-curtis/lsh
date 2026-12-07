export TERM=xterm-256color
while read -r line; do
    printf '%s: ' "$line"
    tput $line | cat -v
    echo
done <<'END'
setaf 1
setaf 9
setaf 200
setab 3
setab 12
setab 100
cup 5 10
csr 1 5
cuu 3
cud 3
cuf 3
cub 3
hpa 4
vpa 4
il 2
dl 2
ech 2
ich 2
dch 2
bold setaf 2 sgr0
END
