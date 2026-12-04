# reading indented key: value lines
cat > c.yml <<'EOF'
name: demo
steps:
  - run: make
  - run: make test
env:
  CI: "true"
EOF
section=
while IFS= read -r line; do
  case $line in
    '  - run: '*) echo "$section step: ${line#*run: }" ;;
    '  '*:*) k=${line%%:*}; v=${line#*: }; echo "$section.${k//[[:space:]]/}=${v//\"/}" ;;
    *:) section=${line%:} ;;
    *:*) echo "${line%%:*}=${line#*: }" ;;
  esac
done < c.yml
