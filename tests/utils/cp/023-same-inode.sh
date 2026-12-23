for option in -a -d -p --preserve=links; do
    printf 'new\n' > new
    printf 'old\n' > old
    before=$(stat -c %i old)
    cp $option new old
    [ "$(stat -c %i old)" = "$before" ] && echo "$option writes into the file"
    ln old other
    printf 'newer\n' > new
    cp $option new old
    cat old other
    stat -c %h old
    rm old other
done
