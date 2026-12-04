# int, sqrt, exp, log, sin, cos and atan2
awk 'BEGIN{print int(3.9), int(-3.9), int("4.5abc"), int(0)}'
awk 'BEGIN{printf "%.6f %.6f %.6f %.6f\n", sqrt(2), exp(1), log(10), exp(log(5))}'
awk 'BEGIN{printf "%.6f %.6f %.6f %.6f\n", sin(1), cos(1), sin(-2.5), cos(10)}'
awk 'BEGIN{printf "%.6f %.6f %.6f %.6f\n", atan2(1, 1), atan2(0, -1), atan2(-1, -1), atan2(1, 0)}'
awk 'BEGIN{pi = atan2(0, -1); printf "%.10f %.10f\n", pi, 4 * atan2(1, 1)}'
awk 'BEGIN{print sqrt(16), exp(0), log(1), 2^0.5, 10^-2}'
awk 'BEGIN{printf "%.4f %.4f %.4f\n", log(0.001), exp(-3), sin(100)}'
