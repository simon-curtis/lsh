# gawk's bit functions and strtonum
awk 'BEGIN{print and(12, 10), or(12, 10), xor(12, 10), lshift(1, 10), rshift(1024, 3), and(7, 6, 3)}'
awk 'BEGIN{print compl(0) > 0, strtonum("0x1F"), strtonum("017"), strtonum("12.5"), strtonum(" 9 ")}'
