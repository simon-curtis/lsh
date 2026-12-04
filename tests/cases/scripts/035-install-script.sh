# a strict-mode install script with a dry run
set -euo pipefail
PREFIX=${PREFIX:-$PWD/prefix}
DRY=${DRY:-0}
run() { if ((DRY)); then echo "+ ${*//"$PWD"/.}"; else "$@"; fi; }
mkdir -p build
printf 'bin\n' > build/tool
printf 'doc\n' > build/README
for pair in tool:bin README:share/doc; do
  src=build/${pair%%:*} dir=$PREFIX/${pair#*:}
  [[ -f $src ]] || { echo "missing $src" >&2; exit 1; }
  run mkdir -p "$dir"
  run cp "$src" "$dir/"
done
DRY=1
run rm -rf "$PREFIX"
find prefix -type f | sort
