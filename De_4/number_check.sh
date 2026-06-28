#!/usr/bin/env bash

read -r -p "Nhập một số nguyên: " number

if ! [[ $number =~ ^-?[0-9]+$ ]]; then
    echo "Vui lòng nhập một số nguyên"
    exit 1
fi

if ((number % 2 == 0)); then
    echo "Số chẵn"
else
    echo "Số lẻ"
fi

if ((number > 0)); then
    echo "Số dương"
elif ((number < 0)); then
    echo "Số âm"
else
    echo "Số không âm, không dương"
fi
