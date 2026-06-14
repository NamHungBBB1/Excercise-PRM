# 🧋 BÀI TẬP: App Bán Trà Sữa (Flutter + Supabase)

> **Mục tiêu:** Mỗi bạn tự tạo một backend Supabase của riêng mình, gắn vào **code mẫu** có sẵn, rồi chạy được app **đăng nhập + quản lý menu trà sữa (Thêm / Xem / Sửa / Xóa)**.
>
> **Bạn KHÔNG phải tự viết code Flutter** — code đã có sẵn trong thư mục này. Việc của bạn là: tạo Supabase, chạy SQL, lấy key, **dán key vào 1 file**, rồi chạy app. Sau đó đọc phần *“Hiểu code”* để giải thích được khi thầy hỏi.

---

## 0. Bạn sẽ học được gì?

- Cách tạo **database trên cloud** bằng Supabase (PostgreSQL).
- Cách app **đăng nhập / đăng ký** người dùng (Supabase Auth).
- **CRUD**: Create – Read – Update – Delete dữ liệu.
- **RLS (Row Level Security)** — bảo mật dữ liệu ở cấp database.
- Kiến trúc **3 lớp** trong Flutter: Model – Service – UI.

---

## 1. Chuẩn bị (làm 1 lần)

| Cần có | Kiểm tra bằng |
|---|---|
| **Flutter SDK** | mở terminal gõ `flutter --version` |
| **Trình soạn code** | VS Code (cài extension *Flutter*) hoặc Android Studio |
| **Chrome** | để chạy app trên web cho nhanh |
| **Tài khoản** GitHub hoặc Google | để đăng nhập Supabase |

> 🪟 **Nếu dùng Windows:** phải **bật Developer Mode** (xem **Bước 7**) nếu không sẽ lỗi *“Building with plugins requires symlink support”*.

> ✅ Gõ `flutter doctor` để chắc chắn Flutter cài đúng (các mục quan trọng có dấu ✓).

---

# PHẦN A — TẠO BACKEND TRÊN SUPABASE

## Bước 1 — Tạo tài khoản & project Supabase

1. Vào https://supabase.com → **Start your project** → đăng nhập bằng GitHub/Google.
2. Bấm **New project**.
3. Điền:
   - **Name:** `trasua` (tên gì cũng được)
   - **Database Password:** bấm *Generate a password* → **lưu lại** (phòng khi cần).
   - **Region:** chọn **Southeast Asia (Singapore)** (gần Việt Nam nhất).
   - **Plan:** Free.
4. Bấm **Create new project** → đợi ~2 phút cho Supabase dựng database.

---

## Bước 2 — Tạo bảng dữ liệu (chạy SQL)

1. Trong project, mở **SQL Editor** (icon `</>` bên trái) → **New query**.
2. Mở file **`sql_tao_bang_trasua.txt`** (nằm cùng thư mục bài tập) → copy **toàn bộ**.
3. Dán vào khung SQL Editor → bấm **Run** (hoặc `Ctrl + Enter`).
4. Thấy báo **“Success. No rows returned”** = thành công ✅

> Đoạn SQL này tạo bảng `drinks` (menu trà sữa), bật **RLS**, thêm **policy** phân quyền, và chèn sẵn **4 món mẫu**.

**Kiểm tra:** mở **Table Editor** → bảng **`drinks`** → thấy 4 món là ổn.

---

## Bước 3 — Tắt xác nhận email (để demo nhanh)

1. Vào **Authentication** → **Sign In / Providers** → mục **Email**.
2. **Tắt** toggle **“Confirm email”** → **Save**.

> Vì sao? Mặc định Supabase bắt bấm link xác nhận trong email mới đăng nhập được. Tắt đi để **đăng ký xong đăng nhập được luôn**, khỏi cấu hình gửi mail. (App thật thì nên bật lại.)

---

## Bước 4 — Lấy URL + Publishable key (rất quan trọng)

App cần **2 thứ** để kết nối: **địa chỉ (URL)** và **chìa khóa (key)**.

**Lấy Project URL:**
- **Settings** → **Data API** → copy **Project URL** (dạng `https://xxxxxxxx.supabase.co`).

**Lấy Publishable key:**
- **Settings** → **API Keys** → tab *“Publishable and secret API keys”* → mục **Publishable key**, dòng `default` → bấm nút **copy**.
- Key này bắt đầu bằng **`sb_publishable_...`**.

> ⚠️ **CHỈ** lấy **Publishable key** (an toàn để nhúng vào app vì đã có RLS bảo vệ).
> **TUYỆT ĐỐI KHÔNG** lấy **Secret key** (`sb_secret_...`) bỏ vào app — nó bỏ qua mọi bảo mật!

---

# PHẦN B — GẮN BACKEND VÀO CODE MẪU

## Bước 5 — Mở project & cài thư viện

1. Mở thư mục bài tập này bằng VS Code.
2. Mở terminal (trong VS Code: `Terminal → New Terminal`) và chạy:
   ```
   flutter pub get
   ```
   (Nếu báo thiếu `supabase_flutter`, chạy: `flutter pub add supabase_flutter`)

---

## Bước 6 — Dán URL + key của BẠN vào code 🔑

Mở file **`lib/config/supabase_config.dart`**. Bạn sẽ thấy 2 dòng có chữ `YOUR_...`:

```dart
class SupabaseConfig {
  static const String url = 'https://YOUR_PROJECT_REF.supabase.co';   // ⬅ dán URL của bạn
  static const String publishableKey = 'YOUR_PUBLISHABLE_KEY';        // ⬅ dán key của bạn
}
```

→ **Thay** `https://YOUR_PROJECT_REF.supabase.co` bằng **Project URL** (Bước 4).
→ **Thay** `YOUR_PUBLISHABLE_KEY` bằng **Publishable key** (Bước 4).

> Đây là **việc quan trọng nhất** của bài tập. Mỗi bạn có URL + key **khác nhau** vì mỗi người có project Supabase riêng. Nhớ giữ nguyên dấu nháy `'...'`.

---

## Bước 7 — (Chỉ Windows) Bật Developer Mode

Nếu chạy app báo lỗi *“Building with plugins requires symlink support / enable Developer Mode”*:

1. Bấm `Windows + R`, gõ `ms-settings:developers` → Enter.
2. Bật **Developer Mode (Chế độ nhà phát triển)** → chọn **Yes**.
3. Đợi vài giây cho Windows cài xong.

---

# PHẦN C — CHẠY & KIỂM THỬ

## Bước 8 — Chạy app

Trong terminal (thư mục bài tập), chạy:
```
flutter run -d chrome
```
*(Lần đầu build hơi lâu ~1–2 phút.)*

## Bước 9 — Kiểm thử đủ luồng

1. **Đăng ký:** nhập email + mật khẩu (≥6 ký tự) → bấm *Đăng ký*.
2. App tự vào màn hình **Menu Trà Sữa** với **4 món mẫu** → ✅ kết nối thành công.
3. **Thêm:** bấm nút **＋** → nhập tên/giá/mô tả → **Lưu** → món mới xuất hiện.
4. **Sửa:** bấm vào 1 món → đổi thông tin → **Lưu**.
5. **Xóa:** bấm icon 🗑️ → xác nhận → món biến mất.
6. **Đăng xuất:** bấm icon ⎋ góc trên phải → quay về màn hình đăng nhập.

> 🎉 Làm được hết = bạn đã hoàn thành bài tập!

---

## 2. Hiểu code (để giải thích với thầy)

### Cấu trúc thư mục `lib/`
```
lib/
├── config/supabase_config.dart   → URL + key kết nối Supabase
├── models/drink.dart             → khuôn dữ liệu 1 món trà sữa
├── services/
│   ├── drink_service.dart        → 4 hàm CRUD (gọi Supabase)
│   └── auth_service.dart         → đăng ký / đăng nhập / đăng xuất
├── screens/
│   ├── auth_gate.dart            → "cổng gác": chưa login→Login, đã login→Home
│   ├── login_screen.dart         → màn hình đăng nhập / đăng ký
│   ├── home_screen.dart          → danh sách menu + nút Thêm/Sửa/Xóa
│   └── drink_form_screen.dart    → form thêm mới / sửa món
└── main.dart                     → khởi tạo Supabase rồi chạy app
```

### Kiến trúc 3 lớp
- **Model** (`drink.dart`): mô tả 1 món gồm gì (tên, giá, mô tả…).
- **Service** (`drink_service.dart`, `auth_service.dart`): nơi **nói chuyện với Supabase**.
- **UI** (các `screen`): chỉ lo **hiển thị**, gọi Service khi cần.

→ Tách lớp để **dễ sửa, dễ hiểu**: đổi giao diện không đụng tới phần lấy dữ liệu, và ngược lại.

### Luồng khi mở app (đọc menu)
```
main() → khởi tạo Supabase → AuthGate
   ├─ chưa đăng nhập → LoginScreen
   └─ đã đăng nhập   → HomeScreen
                         → DrinkService.getDrinks()
                         → supabase.from('drinks').select()  ──▶ Supabase
                         ◀── trả JSON ── kiểm tra RLS (ai cũng xem được)
                         → Drink.fromMap() đổi JSON thành đối tượng
                         → ListView hiển thị
```

### CRUD nằm ở đâu?
| Thao tác | Hàm trong `drink_service.dart` | Lệnh Supabase |
|---|---|---|
| Create (Thêm) | `addDrink` | `.insert(...)` |
| Read (Xem) | `getDrinks` | `.select()` |
| Update (Sửa) | `updateDrink` | `.update(...).eq('id', id)` |
| Delete (Xóa) | `deleteDrink` | `.delete().eq('id', id)` |

> RLS quy định: **ai cũng xem được** menu, nhưng **phải đăng nhập** mới Thêm/Sửa/Xóa được.

---

## 3. Lỗi thường gặp & cách sửa

| Lỗi | Nguyên nhân | Cách sửa |
|---|---|---|
| `Building with plugins requires symlink support` | Windows chưa bật Developer Mode | **Bước 7** |
| App mở nhưng **trắng / lỗi 401 / Invalid API key** | Dán **sai** hoặc **thiếu** URL/key | Kiểm tra lại **Bước 6** (copy đầy đủ key) |
| Đăng ký xong **không vào được** | Chưa tắt *Confirm email* | **Bước 3** |
| `Target of URI doesn't exist: supabase_flutter` | Chưa cài package | chạy `flutter pub get` (**Bước 5**) |
| Menu **trống** | Chưa chạy SQL / chạy lỗi | làm lại **Bước 2**, kiểm tra Table Editor |
| `password should be at least 6 characters` | Mật khẩu quá ngắn | nhập mật khẩu ≥ 6 ký tự |

---

## 4. Checklist nộp bài ✅

- [ ] Tạo được project Supabase riêng.
- [ ] Chạy SQL tạo bảng `drinks` thành công (có 4 món mẫu).
- [ ] Tắt *Confirm email*.
- [ ] Dán đúng URL + Publishable key vào `supabase_config.dart`.
- [ ] App chạy được, đăng ký/đăng nhập được.
- [ ] Thực hiện được đủ **Thêm / Xem / Sửa / Xóa**.
- [ ] Giải thích được kiến trúc 3 lớp + luồng dữ liệu.

---

## 5. Thử thách thêm (nâng cao — không bắt buộc) 🚀

1. Thêm cột `image_url` và hiển thị **ảnh** món trà sữa.
2. Thêm ô **tìm kiếm** theo tên món.
3. Định dạng giá đẹp hơn (vd `35.000 đ`) bằng package `intl`.
4. Thêm bảng `categories` (danh mục) và lọc theo danh mục.
5. Chỉ cho người **đăng nhập** mới thấy nút Thêm/Sửa/Xóa (ẩn với khách).

---

*Chúc các bạn làm bài vui vẻ! 🧋*
