# installer: detect existing files and decide what to install
set -e
prefix=$PWD/prefix
mkdir -p "$prefix/bin" "$prefix/etc"
echo 'old' > "$prefix/bin/app"
echo 'keep=me' > "$prefix/etc/app.conf"

install_file() {
    local rel=$1 content=$2 policy=${3:-overwrite}
    local dest=$prefix/$rel
    if [ ! -e "$dest" ]; then
        mkdir -p "$(dirname "$dest")"
        printf '%s\n' "$content" > "$dest"
        echo "installed $rel"
    elif [[ $policy == preserve ]]; then
        printf '%s\n' "$content" > "$dest.new"
        echo "preserved $rel (new copy at $rel.new)"
    elif [ "$(cat "$dest")" = "$content" ]; then
        echo "unchanged $rel"
    else
        cp "$dest" "$dest.bak"
        printf '%s\n' "$content" > "$dest"
        echo "upgraded $rel"
    fi
}

install_file bin/app 'new binary'
install_file etc/app.conf 'keep=default' preserve
install_file share/man/app.1 '.TH APP 1'
install_file share/man/app.1 '.TH APP 1'

for path in bin etc/app.conf missing bin/app.bak; do
    if [ -d "$prefix/$path" ]; then echo "$path: dir"
    elif [ -s "$prefix/$path" ]; then echo "$path: file"
    else echo "$path: absent"
    fi
done
(cd "$prefix" && find . -type f | sort)
cat "$prefix/etc/app.conf" "$prefix/etc/app.conf.new" "$prefix/bin/app.bak"
