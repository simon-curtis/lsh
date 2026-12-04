# a tiny make-like dependency runner
declare -A deps built
deps[app]='main.o util.o'
deps[main.o]='main.c util.h'
deps[util.o]='util.c util.h'
echo m > main.c; echo u > util.c; echo h > util.h
build() {
  local target=$1 d
  [[ ${built[$target]} ]] && return 0
  for d in ${deps[$target]}; do build "$d" || return; done
  if [[ ${deps[$target]} ]]; then
    echo "building $target from ${deps[$target]}"
    cat ${deps[$target]} > "$target"
  elif [[ ! -f $target ]]; then
    echo "no rule for $target"; return 1
  fi
  built[$target]=1
}
build app
cat app | tr '\n' ' '; echo
deps[doc]='missing.md'
build doc || echo "failed $?"
