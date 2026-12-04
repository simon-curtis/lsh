# reading an INI file into an associative array
cat > app.ini <<'EOF'
# comment
[server]
host = example
port=8080

[client]
name = my app  
EOF
declare -A cfg
section=
while IFS= read -r line || [[ -n $line ]]; do
  line="${line#"${line%%[![:space:]]*}"}"
  line="${line%"${line##*[![:space:]]}"}"
  case $line in
    ''|'#'*) continue ;;
    '['*']') section=${line#[}; section=${section%]} ;;
    *=*)
      k=${line%%=*} v=${line#*=}
      k=${k%"${k##*[![:space:]]}"}
      v=${v#"${v%%[![:space:]]*}"}
      cfg[$section.$k]=$v ;;
  esac
done < app.ini
for k in "${!cfg[@]}"; do echo "$k=[${cfg[$k]}]"; done | sort
