# generating files from here-document templates
gen_unit() {
  local name=$1 port=${2:-80}
  cat > "$name.service" <<EOF
[Unit]
Description=${name^} service
[Service]
ExecStart=/opt/$name/bin/run --port $port
Environment=HOME=\$HOME
EOF
}
gen_unit web 8080
gen_unit worker
cat web.service
grep ExecStart worker.service
