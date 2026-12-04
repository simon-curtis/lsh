# set -e ignores conditions and negation
set -e
if false; then :; fi
while false; do :; done
until true; do :; done
! true
echo "ok $?"
! false
if ! false && false; then :; fi
echo end
