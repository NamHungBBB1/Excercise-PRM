import '../config/supabase_config.dart';
import '../models/drink.dart';

// Service = nơi chứa các hàm "nói chuyện" với bảng `drinks`.
// Tách riêng ra để màn hình (UI) gọi cho gọn, dễ bảo trì.
// Đây chính là 4 thao tác CRUD: Create - Read - Update - Delete.
class DrinkService {
  // READ: lấy tất cả món, mới nhất hiển thị trước.
  Future<List<Drink>> getDrinks() async {
    final data = await supabase
        .from('drinks')
        .select()
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => Drink.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  // CREATE: thêm 1 món mới (cần đăng nhập, do RLS).
  Future<void> addDrink(Drink drink) async {
    await supabase.from('drinks').insert(drink.toMap());
  }

  // UPDATE: sửa 1 món theo id (cần đăng nhập).
  Future<void> updateDrink(int id, Drink drink) async {
    await supabase.from('drinks').update(drink.toMap()).eq('id', id);
  }

  // DELETE: xóa 1 món theo id (cần đăng nhập).
  Future<void> deleteDrink(int id) async {
    await supabase.from('drinks').delete().eq('id', id);
  }
}
