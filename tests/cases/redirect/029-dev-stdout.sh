# >&2 and >&1 inside pipelines
{ echo shown; echo hidden >&2; } 2>/dev/null | tr a-z A-Z
{ echo e >&2; } 2>&1 | tr a-z A-Z
echo f 2>/dev/null 1>&2
echo $?
