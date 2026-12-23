for ((index = 0; index < 2; index++)); do
    echo "$index"
    trap 'echo "[$BASH_COMMAND]"' DEBUG
done
