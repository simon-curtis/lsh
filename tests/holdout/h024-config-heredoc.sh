# write config files with expanding, quoted and tab-stripped heredocs
user_name='dev'
port=8080
paths=(/a /b /c)

cat > server.conf <<EOF
user = $user_name
port = $((port + 1))
paths = ${paths[*]}
count = ${#paths[@]}
literal = \$HOME \`no\` \\ done
joined = one \
two
date = $(echo not-a-date)
quotes = "double" 'single'
EOF

cat > script.sh <<'EOF'
#!/bin/sh
echo "$HOME" `whoami` $((1+1)) \
  continued
EOF

if true; then
	cat > indented.ini <<-END
	[section]
	  key=${user_name^^}
		nested=$port
	END
fi

cat server.conf
echo "---"
cat script.sh
echo "---"
cat indented.ini
echo "---"
cat <<A; cat <<"B"
first $port
A
second $port
B
wc -l <<<"$(cat server.conf)" | tr -d ' '
read -r a b <<EOF
$user_name $port extra
EOF
echo "[$a][$b]"
