# processing a spool directory and moving files
mkdir -p spool done failed
printf 'echo 1\n' > spool/001.job
printf 'bad\n' > spool/002.job
printf 'echo 3\n' > 'spool/003 x.job'
shopt -s nullglob
for job in spool/*.job; do
  name=${job##*/}
  read -r verb rest < "$job"
  if [[ $verb == echo ]]; then echo "ran $name: $rest"; mv "$job" done/
  else echo "rejected $name"; mv "$job" "failed/$name.err"; fi
done
left=(spool/*)
echo "left=${#left[@]}"
ls done failed
