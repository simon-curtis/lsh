# set -f disables pathname expansion
touch q1 q2
set -f
echo q*
x='q?'; echo $x
case q1 in q*) echo case-still-matches;; esac
set +f
echo q*
