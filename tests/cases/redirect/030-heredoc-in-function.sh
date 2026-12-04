# a here-document template inside a function
render() {
  cat <<EOF
name=$1
args=$#
all=$*
EOF
}
render x 'y z'
render
