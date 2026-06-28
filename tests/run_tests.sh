#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT_DIR"

assert_contains() {
    local output=$1
    local expected=$2
    local label=$3

    if [[ "$output" != *"$expected"* ]]; then
        printf 'FAIL: %s\nExpected to contain: %s\nActual: %s\n' "$label" "$expected" "$output" >&2
        exit 1
    fi
}

assert_file_equals() {
    local file=$1
    local expected=$2

    if ! diff -u <(printf '%s\n' "$expected") "$file"; then
        printf 'FAIL: unexpected content in %s\n' "$file" >&2
        exit 1
    fi
}

required_files=(
    De_4/marks.csv
    De_4/marks2.csv
    De_4/mark_extract.csv
    De_4/all_marks.csv
    De_4/high_scores.csv
    De_4/factorial.py
    De_4/network_info.sh
    De_4/number_check.sh
)

for file in "${required_files[@]}"; do
    if [[ ! -f "$file" ]]; then
        printf 'FAIL: missing %s\n' "$file" >&2
        exit 1
    fi
done

python3 -m py_compile De_4/factorial.py
bash -n De_4/network_info.sh De_4/number_check.sh

assert_file_equals De_4/mark_extract.csv $'Diem,HocKy\n7.5,1\n8.5,1\n9.0,2\n6.5,2\n8.0,1'
assert_file_equals De_4/high_scores.csv $'HoTen,MaSV,MonHoc,Diem,HocKy\nTran Minh Anh,2301002,Linux,8.5,1\nLe Hoang Nam,2301003,Mang may tinh,9.0,2\nPham Gia Han,2301005,Python,8.0,1\nDo Thu Trang,2301006,Linux,9.5,2\nBui Quang Huy,2301008,Python,8.2,1'

assert_contains "$(printf '0\n' | python3 De_4/factorial.py)" 'Giai thừa của 0 là: 1' 'factorial of zero'
assert_contains "$(printf '5\n' | python3 De_4/factorial.py)" 'Giai thừa của 5 là: 120' 'factorial of five'
assert_contains "$(printf '%s\n' '-1' | python3 De_4/factorial.py)" 'n phải là số nguyên không âm' 'negative factorial'

number_output=$(printf '%s\n' '-4' | bash De_4/number_check.sh)
assert_contains "$number_output" 'Số chẵn' 'negative even parity'
assert_contains "$number_output" 'Số âm' 'negative even sign'

zero_output=$(printf '0\n' | bash De_4/number_check.sh)
assert_contains "$zero_output" 'Số chẵn' 'zero parity'
assert_contains "$zero_output" 'Số không âm, không dương' 'zero sign'

network_output=$(bash De_4/network_info.sh)
assert_contains "$network_output" 'Địa chỉ IP:' 'network IP label'
assert_contains "$network_output" 'Tên host:' 'network hostname label'

printf 'PASS: De 4 tests passed\n'
