# local x=$(false) hides the failure from set -e
set -e
f() { local x=$(false); echo masked; local y; y=$(false); echo not-reached; }
f
echo no
