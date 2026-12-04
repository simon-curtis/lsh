# append a managed block to a shell profile and update it on rerun
profile=$HOME/.profile_test
printf 'export A=1\nalias ll="ls -l"\n' > "$profile"
begin='# >>> tool >>>'
end='# <<< tool <<<'

write_block() {
    if grep -qF "$begin" "$profile"; then
        sed "/^$begin\$/,/^$end\$/d" "$profile" > "$profile.new"
        mv "$profile.new" "$profile"
        echo "replacing block"
    else
        echo "adding block"
    fi
    {
        echo "$begin"
        printf 'export TOOL_%s\n' "$@"
        echo "$end"
    } >> "$profile"
}

write_block HOME=/opt/tool
write_block HOME=/opt/tool2 "MODE='fast mode'"
cat "$profile"
echo "lines=$(wc -l < "$profile")"
(
    source "$profile"
    echo "A=$A TOOL_HOME=$TOOL_HOME MODE=[$TOOL_MODE]"
)
echo "outside: ${TOOL_HOME:-unset}"
. "$profile"
echo "sourced: $TOOL_HOME"
ls -a "$HOME" | grep profile
