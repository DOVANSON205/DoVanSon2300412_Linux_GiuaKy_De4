<div align="center">

# Bài tập Linux giữa kỳ

**Lời giải Đề số 4**

| Họ và tên | Mã sinh viên |
| --- | --- |
| Đỗ Văn Sơn | 2300412 |

</div>

## Cấu trúc thư mục

```text
.
├── De_4/                 # Dữ liệu, kết quả CSV và chương trình của Đề số 4
├── assets/               # Ảnh sơ đồ và ảnh chụp mã nguồn
├── diagrams/             # Tệp nguồn sơ đồ
├── tests/run_tests.sh    # Kiểm thử tự động
└── README.md
```

## Nội dung bài làm

### Câu 1: Trích xuất điểm và học kỳ

File `De_4/marks.csv` gồm họ tên, mã sinh viên, môn học, điểm và học kỳ.

Lệnh lấy cột điểm và học kỳ lưu vào `mark_extract.csv`:

```bash
cd De_4
cut -d',' -f4,5 marks.csv > mark_extract.csv
```

### Câu 2: Nối file và lọc điểm cao

File `marks2.csv` được tạo thêm cùng cấu trúc với `marks.csv`.

Lệnh nối hai file và chỉ giữ một dòng tiêu đề:

```bash
{ head -n 1 marks.csv; tail -n +2 marks.csv; tail -n +2 marks2.csv; } > all_marks.csv
```

Lệnh dùng `grep` lọc các dòng có điểm từ 8 trở lên:

```bash
{ head -n 1 all_marks.csv; tail -n +2 all_marks.csv | grep -E ',(8(\.[0-9]+)?|9(\.[0-9]+)?|10(\.0+)?),'; } > high_scores.csv
```

### Câu 3: Tính giai thừa

Chương trình `factorial.py` nhập số nguyên `n`, kiểm tra dữ liệu đầu vào và in ra giai thừa của `n`.

```bash
python3 factorial.py
```

![Ảnh chụp mã nguồn factorial.py](assets/code-factorial.png)

![Sơ đồ xử lý factorial.py](assets/factorial.png)

### Câu 4: In thông tin mạng

Script `network_info.sh` in địa chỉ IP bằng `hostname -I` và in tên host bằng `hostname`.

```bash
chmod +x network_info.sh
./network_info.sh
```

![Ảnh chụp mã nguồn network_info.sh](assets/code-network-info.png)

### Câu 5: Kiểm tra số

Script `number_check.sh` nhập một số nguyên, kiểm tra chẵn/lẻ và dương/âm.

```bash
chmod +x number_check.sh
./number_check.sh
```

![Ảnh chụp mã nguồn number_check.sh](assets/code-number-check.png)

![Sơ đồ xử lý number_check.sh](assets/number-check.png)

## Kiểm thử

Chạy kiểm thử từ thư mục gốc:

```bash
bash tests/run_tests.sh
```

Bộ kiểm thử kiểm tra cú pháp Python, cú pháp Bash, nội dung các file CSV kết quả và một số trường hợp nhập liệu đại diện.

## Yêu cầu môi trường

- Linux và Bash.
- Python 3.
- Các lệnh `cut`, `grep`, `tail` và `hostname`.
