# builtins print their help for --help and reject options they do not take, with a usage line
report() { sed 's/^.*\.sh: //'; }
for c in 'cd -z' 'read --bogus' 'exec -z' 'export -z' 'local -z' 'declare +z' 'unset -z' 'pwd -z' 'read -p' 'builtin type -z' 'eval -z'; do
  f() { eval "$c"; }
  f 2>&1 | report
  echo "status ${PIPESTATUS[0]}"
done
cd --help | head -3; echo "status ${PIPESTATUS[0]}"
exit --help | head -2
help -d read type
help -s cd
help times
echo --help
