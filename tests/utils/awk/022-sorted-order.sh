# PROCINFO["sorted_in"], asort and asorti
awk 'BEGIN{a["b"] = 3; a["a"] = 10; a["c"] = 2; PROCINFO["sorted_in"] = "@ind_str_asc"; for (k in a) printf "%s ", k; print ""
  PROCINFO["sorted_in"] = "@ind_str_desc"; for (k in a) printf "%s ", k; print ""
  PROCINFO["sorted_in"] = "@val_num_asc"; for (k in a) printf "%s ", k; print ""
  PROCINFO["sorted_in"] = "@val_num_desc"; for (k in a) printf "%s ", k; print ""}'
awk 'BEGIN{a[10]; a[9]; a[100]; PROCINFO["sorted_in"] = "@ind_num_asc"; for (k in a) printf "%s ", k; print ""}'
awk 'BEGIN{n = split("pear apple fig", a); asort(a); for (i = 1; i <= n; i++) printf "%s ", a[i]; print ""}'
awk 'BEGIN{n = split("10 9 100 2", a); asort(a); for (i = 1; i <= n; i++) printf "%s ", a[i]; print ""}'
awk 'BEGIN{x["b"] = 1; x["a"] = 2; n = asorti(x, y); print n, y[1], y[2], x["b"]}'
awk 'BEGIN{x[1] = "z"; x[2] = "y"; n = asort(x, y); print n, y[1], y[2], x[1]}'
