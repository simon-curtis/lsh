# normalising paths in pure shell
normalize() {
  local IFS=/ part
  local -a out=()
  set -f
  for part in $1; do
    case $part in
      ''|.) ;;
      ..) ((${#out[@]})) && unset 'out[-1]' ;;
      *) out+=("$part") ;;
    esac
  done
  set +f
  echo "/${out[*]}"
}
for p in /a/b/../c a//./b/ ../../x /a/b/c/../../.. '/s p/*/q'; do normalize "$p"; done
add_path() { case ":$P:" in *":$1:"*) ;; *) P=${P:+$P:}$1 ;; esac; }
P=; add_path /bin; add_path /opt; add_path /bin; echo "$P"
