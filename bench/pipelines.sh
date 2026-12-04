# short pipelines of the common tools, as build and git scripts run them
for ((i = 0; i < 300; i++)); do
  echo "line $i of text" | tr 'a-z' 'A-Z' | sed 's/LINE/row/' | cut -d' ' -f1-2 >/dev/null
done
printf '%s\n' {1..2000} | sort -r | head -3 | wc -l
