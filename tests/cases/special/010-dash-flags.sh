# $- lists the set options
set -e
case $- in *e*) echo has-e;; *) echo no-e;; esac
set +e -u
case $- in *e*) echo has-e;; *) echo no-e;; esac
case $- in *u*) echo has-u;; esac
case $- in *i*) echo interactive;; *) echo script;; esac
