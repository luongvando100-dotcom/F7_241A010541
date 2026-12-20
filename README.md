# F7_241A010541

Ứng dụng ghi chú Flutter cho Lab F7, sử dụng SQLite (`sqflite`) để lưu dữ
liệu và `shared_preferences` để lưu thiết lập.

## Chức năng

- Tạo, xem, sửa và xóa ghi chú; có thể hoàn tác thao tác xóa.
- Tìm kiếm theo tiêu đề và nội dung.
- Ghim ghi chú và sắp xếp theo thời gian hoặc tiêu đề.
- Ghi nhớ chế độ sáng/tối và kiểu sắp xếp sau khi mở lại ứng dụng.
- Lưu ghi chú cục bộ để dữ liệu còn sau khi đóng ứng dụng.

## Chạy ứng dụng

Cần cài Flutter SDK (3.35 trở lên) và SDK phù hợp với nền tảng cần chạy.
SQLite dùng backend native trên Android/iOS và FFI trên Windows/Linux/macOS.

```shell
flutter pub get
flutter run
```

Chạy phân tích tĩnh:

```shell
flutter analyze
```
