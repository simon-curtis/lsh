# the status of if with no branch taken is zero
if false; then :; fi; echo $?
if false; true; then echo list-uses-last; fi
if true; then (exit 4); fi; echo $?
if false; then :; else false; fi; echo $?
if ! false; then echo negated; fi
