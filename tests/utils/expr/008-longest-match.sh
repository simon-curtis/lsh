# the longest match from the start counts, and a back-reference matches its group again
expr abc : 'a\|abc'
expr xabab : 'x\(ab\)\1'
expr xabac : 'x\(ab\)\1'
expr xaby : 'x\(a\|ab\)y'
