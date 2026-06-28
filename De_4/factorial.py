#!/usr/bin/env python3

try:
    n = int(input("Nhập số nguyên n: "))
except ValueError:
    print("Vui lòng nhập một số nguyên")
    raise SystemExit(1)

if n < 0:
    print("n phải là số nguyên không âm")
else:
    factorial = 1
    for number in range(2, n + 1):
        factorial *= number

    print(f"Giai thừa của {n} là: {factorial}")
