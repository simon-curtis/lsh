date -d garbage
echo "rc=$?"
date +%Y extra
echo "rc=$?"
touch -d @1234567890 f
date -r f +%s
date -d @1704067200 '+%G-W%V-%u'
date -d @1735603200 '+%G-W%V-%u'
