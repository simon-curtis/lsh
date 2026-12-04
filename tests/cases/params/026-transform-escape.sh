# ${x@E} expands backslash escapes like $'...'
x='a\tb\nc\x41'
printf '%s\n' "${x@E}"
y='no escapes'
echo "${y@E}"
