printf 'apple\nbanana\navocado\n' > f
nl -bp'^a' f
printf 'h\n\\:\\:\\:\nhead\n\\:\\:\nbody\n\\:\nfoot\n' > g
nl g
nl -ha -fa g
