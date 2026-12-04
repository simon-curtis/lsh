# deciding which CI jobs to run from changed paths
changed='compiler/lexer/a.low
docs/design.md
compiler/parser/b.low
README.md
site/src/x.css'
declare -A job
while IFS= read -r path; do
  case $path in
    compiler/*) job[compiler]=1 ;;
    docs/*|*.md) job[docs]=1 ;;
    site/*) job[site]=1 ;;
  esac
done <<< "$changed"
printf 'run %s\n' "${!job[@]}" | sort
printf '%s\n' "$changed" | cut -d/ -f1 | sort -u | paste -sd' ' -
