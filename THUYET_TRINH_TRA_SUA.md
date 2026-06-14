# 🧋 THUYẾT TRÌNH (~5 phút) — App Bán Trà Sữa
### Chủ đề: Quy trình xây dựng & Cơ chế hoạt động (Flutter + Supabase)

> **Cách dùng:** Mỗi mục dưới đây = 1 slide. Phần *"Nói"* là lời thoại đã viết sẵn, đọc tự nhiên là vừa ~5 phút. Phần *"Slide"* là chữ ngắn để chiếu lên.

---

## Slide 1 — Mở đầu  ⏱️ ~20s

**Slide:**
- App Bán Trà Sữa 🧋
- Flutter (giao diện) + Supabase (backend)
- Chức năng: Đăng nhập + Quản lý menu (Thêm/Xem/Sửa/Xóa)

**Nói:**
> "Em xin trình bày đồ án **App Bán Trà Sữa**, xây bằng **Flutter** và **Supabase**. App cho phép **đăng nhập** và **quản lý menu** trà sữa với đầy đủ **Thêm – Xem – Sửa – Xóa**. Sau đây em xin nói về **quy trình xây dựng** và **cơ chế hoạt động**."

---

## Slide 2 — Công nghệ & Lý do chọn  ⏱️ ~40s

**Slide:**
- **Flutter (Dart):** 1 bộ code → chạy Web/Android/iOS
- **Supabase:** Backend dựng sẵn (BaaS) = Database + API + Auth
- → Không phải tự code server

**Nói:**
> "App dùng **Flutter** để làm giao diện — ưu điểm là viết một lần chạy được nhiều nền tảng. Phần backend dùng **Supabase**, là dịch vụ *Backend-as-a-Service*: nó cho sẵn **database, API và đăng nhập**. Nhờ vậy nhóm em **không phải tự dựng server**, tập trung làm tính năng, rất hợp cho mini project."

---

## Slide 3 — Kiến trúc tổng thể  ⏱️ ~50s

**Slide (sơ đồ):**
```
   APP FLUTTER (máy người dùng)         SUPABASE (cloud)
 ┌────────────────────────┐         ┌──────────────────────┐
 │  UI  →  Service  →  Model│ ──API──▶│ Database + Auth + RLS │
 └────────────────────────┘ ◀─JSON──└──────────────────────┘
```

**Nói:**
> "Hệ thống gồm **2 phía**: **App** chạy ở máy người dùng, và **Supabase** nằm trên cloud. App **không chứa dữ liệu**, mỗi lần cần thì gửi yêu cầu lên Supabase. Bên trong app, em chia **3 lớp**: **UI** lo hiển thị, **Service** lo gọi Supabase, **Model** là khuôn dữ liệu. Tách lớp giúp code **gọn và dễ bảo trì**."

---

## Slide 4 — Cơ chế: Đăng nhập & Đọc dữ liệu  ⏱️ ~70s

**Slide:**
- Mở app → khởi tạo Supabase → **AuthGate**
  - Chưa đăng nhập → Login | Đã đăng nhập → Home
- Đọc menu: `UI → Service → .from('drinks').select() → DB → JSON → hiển thị`

**Nói:**
> "Khi mở app, hàm `main` **khởi tạo kết nối Supabase** rồi tới **AuthGate** — đây là cổng gác: **chưa đăng nhập** thì hiện màn hình Login, **đã đăng nhập** thì vào Home.
> Ở màn Home, để lấy menu: lớp **UI** gọi lớp **Service**, Service gọi lệnh `from('drinks').select()`. Lệnh này đi tới **API mà Supabase tự sinh** từ bảng, database trả về **JSON**, app đổi JSON thành đối tượng rồi hiển thị lên danh sách. **Điểm hay là em không phải viết API** — Supabase tự tạo khi mình tạo bảng."

---

## Slide 5 — Cơ chế: CRUD & Bảo mật RLS  ⏱️ ~60s

**Slide:**
| Thao tác | Lệnh |
|---|---|
| Create / Read / Update / Delete | `insert / select / update / delete` |

- **RLS (Row Level Security):** bảo mật ngay ở database
- Ai cũng **xem** được menu — phải **đăng nhập** mới Thêm/Sửa/Xóa

**Nói:**
> "Bốn thao tác **CRUD** tương ứng 4 lệnh: insert, select, update, delete.
> Điểm quan trọng về **bảo mật** là **RLS** — phân quyền ngay tại database. Em đặt luật: **ai cũng xem được** menu, nhưng **phải đăng nhập** mới được thêm, sửa, xóa. Nhờ RLS mà cái *key* gắn trong app vẫn **an toàn** — kể cả lộ ra, người lạ cũng chỉ xem được chứ không phá được dữ liệu."

---

## Slide 6 — Demo trực tiếp  ⏱️ ~40s

**Slide:**
- Đăng ký → Đăng nhập → Thêm → Sửa → Xóa → Đăng xuất

**Nói:**
> "Em xin demo nhanh: đăng ký một tài khoản, app tự vào menu. Em **thêm** một món mới — nó lưu lên Supabase ngay. Em **sửa** giá, **xóa** một món, danh sách cập nhật tức thì. Cuối cùng **đăng xuất** quay về màn hình đăng nhập."

*(Mẹo: mở sẵn app + tab Table Editor của Supabase để cho thấy dữ liệu thay đổi thật.)*

---

## Slide 7 — Kết luận  ⏱️ ~20s

**Slide:**
- Flutter + Supabase = làm app **full-stack** nhanh
- Hiểu được: kiến trúc 3 lớp, luồng dữ liệu, CRUD, RLS

**Nói:**
> "Tóm lại, kết hợp **Flutter và Supabase** giúp xây một app hoàn chỉnh **nhanh chóng mà không cần tự code backend**. Qua đồ án, nhóm em nắm được **kiến trúc 3 lớp, luồng dữ liệu, CRUD và bảo mật RLS**. Em xin hết, cảm ơn thầy và các bạn đã lắng nghe ạ."

---

### ⏱️ Tổng thời lượng: ~5 phút
### 🗣️ Mẹo nhỏ
- Nói chậm, mỗi slide nhìn 1–2 ý chính, đừng đọc nguyên màn hình.
- Câu "tủ" nếu bị hỏi: *"Supabase là Backend-as-a-Service — tự sinh API từ bảng, bảo mật bằng RLS."*
