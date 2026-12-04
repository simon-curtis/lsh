# a pipe at the end of a line continues the pipeline
printf 'x\ny\n' |
  # comment between
  tr a-z A-Z |

  cat
true &&
  echo and-next-line ||
  echo no
