# 🧋 Bài tập: App Bán Trà Sữa (Flutter + Supabase)

App quản lý menu trà sữa: **Đăng nhập + CRUD** (Thêm / Xem / Sửa / Xóa).

## 👉 Bắt đầu từ đâu?

**Đọc file [`HUONG_DAN_TRA_SUA.md`](./HUONG_DAN_TRA_SUA.md) và làm theo từng bước.**

## Tóm tắt nhanh (chi tiết xem file hướng dẫn)

1. Tạo project trên https://supabase.com
2. Mở **SQL Editor** → chạy file [`sql_tao_bang_trasua.txt`](./sql_tao_bang_trasua.txt)
3. **Authentication** → tắt *Confirm email*
4. Lấy **Project URL** + **Publishable key** → dán vào `lib/config/supabase_config.dart`
5. `flutter pub get` → `flutter run -d chrome`
   - 🪟 Windows: nhớ bật **Developer Mode** trước.

## Cấu trúc code

```
lib/
├── config/supabase_config.dart   ← DÁN URL + KEY CỦA BẠN VÀO ĐÂY
├── models/drink.dart             ← khuôn dữ liệu 1 món
├── services/
│   ├── drink_service.dart        ← CRUD
│   └── auth_service.dart         ← đăng nhập / đăng ký
├── screens/
│   ├── auth_gate.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   └── drink_form_screen.dart
└── main.dart
```
