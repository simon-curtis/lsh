# source and . run a file in the current shell
cat > lib.sh <<'EOF'
LIBVAR=loaded
libfn() { echo "libfn $1"; }
echo "args=$# $*"
return 4
echo not-reached
EOF
set -- keep
. ./lib.sh; echo $?
libfn $LIBVAR
source ./lib.sh a b; echo "$*"
