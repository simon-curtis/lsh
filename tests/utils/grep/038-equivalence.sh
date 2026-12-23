letters() { printf '%s\n' e é E É x ø o ß æ a ² 2 - b ⓔ; }
for locale in C.UTF-8 en_US.UTF-8; do
    export LC_ALL=$locale
    for pattern in '[[=e=]]' '[[=é=]]' '[^[=e=]]' '[[.é.]]' '[[.e.]]' '[[=ee=]]' '[[=ø=]x]' '[[=2=]]' '[a-[=c=]]' '[[=a=]-c]' '[[==]]' '[[=e=][:digit:]]' '^[[=E=]]$'; do
        echo "$locale $pattern"
        letters | grep "$pattern" 2>&1 | tr '\n' ' '
        echo
        letters | sed -n "/$pattern/p" 2>&1 | tr '\n' ' '
        echo
        [[ é =~ $pattern ]] 2> /dev/null
        echo "$?"
    done
done
letters | awk '/[[=e=]]/' | tr '\n' ' '
letters | LC_ALL=C.UTF-8 awk '/[[=é=]]/ || /[[.ø.]]/' | tr '\n' ' '
