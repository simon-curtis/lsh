here=$PWD
case $here in
    /tmp/*) [ -n "$TEMP" ] && here=${TEMP//\\//}${here#/tmp} ;;
    /[a-z]/*) [ -d "${here:1:1}:/" ] && here=${here:1:1}:${here:2} ;;
esac
mkdir -p "$here/a/b" 2>&1
echo "rc=$?"
mkdir -p "$here/a/b" 2>&1
echo "rc=$?"
mkdir -pv "$here/a/b/c" | wc -l
ls -R a
