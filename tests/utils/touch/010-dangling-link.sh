# needs: symlinks
ln -s nofile l; ln -s loop loop; ln -s no/such m; touch l; ls; touch -c l; ln -s q1 k; touch -c k; ls; touch -h k; ls; touch loop m; touch -c loop; touch -c m; touch -c nn; echo $?; touch -h zz; echo $?; ls; touch -h -c yy; echo $?; touch ''; touch no/a; touch d/; mkdir d; touch d/ d; echo $?; touch -a -d @5 l; stat -c '%X %n' nofile; ln -s w1 w; touch -d @7 w; stat -c %Y w1;
