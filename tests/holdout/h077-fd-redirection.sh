# redirect and duplicate file descriptors for logging
exec 3>log.txt
log() { echo "[$1] ${*:2}" >&3; }
log info starting up
{
    echo "to stdout"
    echo "to stderr" >&2
    log warn inside group
} > out.txt 2> err.txt
echo "out: $(cat out.txt) | err: $(cat err.txt)"

both() { echo O; echo E >&2; }
both > c1 2>&1
both 2>&1 > c2 | tr 'E' 'e'
both &> c3
both &>> c3
both >c4 2>/dev/null
for f in c1 c2 c3 c4; do echo "$f: $(paste -sd, $f)"; done

swap=$(both 3>&1 1>&2 2>&3 2>/dev/null)
echo "swap captured nothing: [$swap]"
captured=$(both 2>&1 1>/dev/null)
echo "stderr only: [$captured]"

exec 5>&1
exec > redirected.txt
echo hidden line
echo another
exec >&5 5>&-
echo "back; file has $(wc -l < redirected.txt | tr -d ' ') lines"
exec 3>&-
cat log.txt
echo one > f; echo two >> f; echo three >| f; cat f
set -C
echo four > f 2>/dev/null || echo "noclobber blocked ($?)"
echo five >| f; cat f
set +C
< f tr a-z A-Z
