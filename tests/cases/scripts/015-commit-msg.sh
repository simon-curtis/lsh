# a commit-msg hook validating the subject line
check() {
  local subject
  IFS= read -r subject < "$1"
  local re='^(feat|fix|docs|build)(\(([a-z,]+)\))?: (.+)$'
  if [[ ! $subject =~ $re ]]; then echo "reject: $subject"; return 1; fi
  if (( ${#subject} > 50 )); then echo "too long"; return 1; fi
  echo "ok type=${BASH_REMATCH[1]} topic=${BASH_REMATCH[3]:-none}"
}
for m in 'fix(parser,ast): handle empty input' 'docs: readme' 'wip' \
  'feat(x): this subject line is much too long to be accepted by the hook'; do
  printf '%s\n\nbody\n' "$m" > MSG
  check MSG || echo "status $?"
done
