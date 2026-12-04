# -o tests a shell option
[ -o errexit ] || echo off
set -e
[[ -o errexit ]] && echo on
[ -o noglob ] || echo glob-on
