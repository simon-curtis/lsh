# loading KEY=VALUE lines and exporting them
printf '%s\n' 'A=1' '# no' 'B="two words"' "C='3'" 'BAD LINE' 'D=' > .env
while IFS='=' read -r key value; do
  [[ $key =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || continue
  value=${value%\"}; value=${value#\"}
  value=${value%\'}; value=${value#\'}
  export "$key=$value"
done < .env
for v in A B C D; do printf '%s=<%s>\n' $v "${!v}"; done
printenv B
