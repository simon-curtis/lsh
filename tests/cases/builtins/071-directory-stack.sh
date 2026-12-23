base=$PWD
mkdir one two three
short() { sed "s,.*line [0-9]*: ,,; s,$base,.,g"; }
{
    pushd; echo "$?"
    popd; echo "$?"
    pushd one; pushd ../two; pushd ../three
    dirs -v
    dirs -p
    dirs +1; dirs -0; dirs -v -1; dirs +7; echo "$?"
    pushd +1; pwd
    pushd -1; pwd
    pushd; pwd
    popd +1
    popd -n; pwd
    popd -0; echo "$?"
    pushd -n "$base/two"; dirs; pwd
    pushd missing; echo "$?"
    pushd one two; echo "$?"
    pushd +word; echo "$?"
    popd word; echo "$?"
    pushd +8; echo "$?"
    dirs word; echo "$?"
    dirs -c; dirs
    HOME=$base; dirs; dirs -l
} 2>&1 | short
