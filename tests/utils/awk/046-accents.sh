export LC_ALL=C.UTF-8
echo 'aéb éà' | awk '{print length(), length($1), substr($0,2,1), substr($0,0,3), substr($0,3), index($0,"b"), index($0,"à"), index($0,"z")}'
echo 'aéb' | awk '{printf "%5s|%-5s|%.2s|%c|%c|%c|%3c|\n", $0, $0, $0, substr($0,2), 233, 8364, "é"}'
echo 'xéàz' | awk '{match($0,/[éà]+/); print RSTART, RLENGTH; match($0,/z/,m); print m[0], m[0,"start"], m[0,"length"]; print gensub(/(.)(.)/,"\\2\\1","g"); n=split($0,a,""); print n, a[3]}'
echo 'ÉCOLE été' | awk 'BEGIN{IGNORECASE=1} {print tolower($0), toupper($0)} /école/{print "hit", index($0,"ÉTÉ"), "É"=="é"}'
echo 'aéb' | awk 'BEGIN{FS=""}{print NF, $2}'
echo 'ééabàà12' | awk 'BEGIN{FIELDWIDTHS="2 2 1:2 *"}{for(i=1;i<=NF;i++) printf "[%s]", $i; print ""}'
echo 'aéb' | LC_ALL=C awk '{print length(), index($0,"b"), toupper($0)}'
