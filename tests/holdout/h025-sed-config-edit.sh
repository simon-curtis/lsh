# idempotently edit a config file with sed
set -euo pipefail
cat > app.conf <<'EOF'
# application settings
host=localhost
port=3000
#debug=false
paths=/usr/local
name = spaced
EOF

set_key() {
    local key=$1 value=$2 file=${3:-app.conf}
    local escaped=${value//\\/\\\\}
    escaped=${escaped//&/\\&}
    escaped=${escaped//|/\\|}
    if grep -q "^$key=" "$file"; then
        sed -i "s|^$key=.*|$key=$escaped|" "$file"
    elif grep -q "^#$key=" "$file"; then
        sed -i "s|^#$key=.*|$key=$escaped|" "$file"
    else
        printf '%s=%s\n' "$key" "$value" >> "$file"
    fi
}

set_key port 8443
set_key debug true
set_key paths '/opt/app/bin'
set_key token 'a&b|c\d'
set_key port 9000
set_key token 'z&z'
set_key host '0.0.0.0'

sed -i 's/^name *= */name=/' app.conf
sed -i '/^# /d' app.conf
cat app.conf
echo "---"
sed -n '/^port=/,/^paths=/p' app.conf
sed -e 's/\(.*\)=\(.*\)/\2 <- \1/' app.conf | sed -n '1,3p'
grep -c '=' app.conf
