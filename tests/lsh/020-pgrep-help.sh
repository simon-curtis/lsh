# pgrep and pkill answer --help themselves where no program of that name can
case $OSTYPE in
windows) ;;
*) PATH=/nonexistent ;;
esac
pgrep --help
echo "rc=$?"
pkill -h | head -6
