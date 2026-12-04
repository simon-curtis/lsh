# -p names the function before each hunk, and alone it gives context format
printf 'int main(void)\n{\n  a();\n  b();\n  c();\n  d();\n  e();\n}\nstatic int helper_with_a_really_long_name_here(int x)\n{\n  return x;\n}\n' > p1.c
sed 's/c();/C();/; s/return x;/return x+1;/' p1.c > p2.c
diff -p p1.c p2.c | tail -n +3
diff -up p1.c p2.c | tail -n +3
diff -p -U1 p1.c p2.c | tail -n +3
