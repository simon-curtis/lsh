dir=${TMPDIR:-/tmp}/lsh-type-$$
mkdir -p "$dir/a" "$dir/b"
printf '#!/bin/sh\n' > "$dir/a/tool"; printf '#!/bin/sh\n' > "$dir/b/tool"
chmod +x "$dir/a/tool" "$dir/b/tool"
shopt -s expand_aliases
tool() { :; }
alias tool='tool -v'
look() { local PATH=$dir/a:$dir/b; type "$@"; }
for o in -t -at -p -P -aP -ft -fP; do
    echo "== $o"
    look $o tool echo if nosuch 2>&1 | sed "s|$dir|DIR|; s|^.*: type|type|"
    echo "rc=${PIPESTATUS[0]}"
done
look -P -- tool | sed "s|$dir|DIR|"
type -- if
kill -0 $$; echo "kill $?"
kill -0 -- $$; echo "kill $?"
rm -rf "$dir"
