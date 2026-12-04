# a pre-push hook reading ref lines from stdin
zero=0000000000000000000000000000000000000000
hook() {
  local rc=0 lref lsha rref rsha
  while read -r lref lsha rref rsha; do
    if [ "$lsha" = "$zero" ]; then echo "delete ${rref#refs/heads/}"; continue; fi
    case $rref in
      refs/heads/main|refs/heads/release/*) echo "protected ${rref#refs/heads/}"; rc=1 ;;
      refs/tags/*) echo "tag ${rref##*/}" ;;
      *) echo "push ${rref#refs/heads/} ${lsha:0:7}" ;;
    esac
  done
  return $rc
}
hook <<EOF
refs/heads/f abcdef1234567 refs/heads/feature/x $zero
x $zero refs/heads/old abc
refs/heads/main 1234567890 refs/heads/main $zero
refs/tags/v1 fedcba987 refs/tags/v1 $zero
EOF
