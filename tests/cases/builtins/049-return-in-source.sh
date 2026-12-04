# return ends a sourced file from inside a loop
cat > s.sh <<'EOF'
for i in 1 2 3; do
  [ $i = 2 ] && return 6
  echo $i
done
EOF
. ./s.sh
echo $?
return 2>/dev/null
echo $?
