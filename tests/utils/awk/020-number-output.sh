# numbers print through OFMT and convert to strings through CONVFMT, and integers print whole
awk 'BEGIN{print 3.14159265, 1e6, 1e7, 123456789, 1e30, 0.000001, 1/7}'
awk 'BEGIN{OFMT = "%.2f"; print 3.14159, 2, 2.0; x = 3.14159; print x ""}'
awk 'BEGIN{CONVFMT = "%.2f"; x = 3.14159; y = x ""; print y, x}'
awk 'BEGIN{CONVFMT = "%.3g"; a[0.123456] = 1; for (k in a) print k}'
awk 'BEGIN{x = 17; a[x / 2] = 1; a[x] = 1; for (k in a) print k}' | sort
awk 'BEGIN{print -1e30, 2^63, 2^64, -2^63}'
awk 'BEGIN{print 1e300 * 1e300, -1e300 * 1e300}'
