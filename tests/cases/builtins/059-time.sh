{ time -p true; } 2>&1 | sed 's/[0-9.]*$/N/'
TIMEFORMAT='%%took'
{ time true; } 2>&1
TIMEFORMAT='r=%0R u=%0U'
{ time sleep 0; } 2>&1
