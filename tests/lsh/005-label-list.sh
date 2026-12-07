# label defines, lists and shows names for directories
printf '%s\n' 'label' 'label a /x/one' 'label b-2 ~/two' 'label a /x/three' 'label _c two' 'label' 'label b-2' 'label zz 2>/dev/null; echo "status=$?"' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
