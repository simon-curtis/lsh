# a pre-commit hook checking a list of staged files
mkdir src
printf 'ok\n' > src/good.sh
printf 'trailing  \n' > src/space.sh
printf 'x\tTODO\n' > src/todo.sh
printf 'data\n' > notes.md
printf '%s\n' src/good.sh src/space.sh src/todo.sh notes.md gone.sh > staged
status=0
while IFS= read -r file; do
  [[ -f $file ]] || continue
  case $file in
    *.sh)
      if grep -q '[[:space:]]$' "$file"; then echo "$file: trailing whitespace"; status=1; fi
      if grep -n TODO "$file" >/dev/null; then echo "$file: TODO"; status=1; fi
      ;;
    *) echo "$file: skipped" ;;
  esac
done < staged
exit $status
