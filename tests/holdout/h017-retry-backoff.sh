# retry a flaky command with exponential backoff using counters
set -u
echo 0 > attempts

flaky() {
    local need=$1 n
    n=$(<attempts)
    n=$((n+1))
    echo "$n" > attempts
    (( n >= need )) && return 0
    return $((10 + n))
}

retry() {
    local max=$1 delay=1 try=1 rc
    shift
    until "$@"; do
        rc=$?
        if ((try >= max)); then
            echo "giving up after $try tries (inside-until rc=$rc)"
            return 1
        fi
        echo "try $try failed (rc=$rc), waiting ${delay}u"
        ((delay *= 2, try++))
        sleep 0.01
    done
    echo "success on try $try after total wait $((delay - 1))u"
}

retry 5 flaky 4
echo "result=$? attempts=$(cat attempts)"
echo 0 > attempts
retry 3 flaky 10
echo "result=$? attempts=$(cat attempts)"

i=0
while :; do
    ! flaky 6 || break
    ((++i > 10)) && break
done
echo "extra loops=$i attempts=$(< attempts)"
