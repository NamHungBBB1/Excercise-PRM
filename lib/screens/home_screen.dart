import 'package:flutter/material.dart';
import '../models/drink.dart';
import '../services/drink_service.dart';
import '../services/auth_service.dart';
import 'drink_form_screen.dart';

// Màn hình chính: danh sách trà sữa + các nút CRUD.
//   • Xem (READ)   : danh sách lấy từ Supabase
//   • Thêm (CREATE): nút + ở góc dưới
//   • Sửa (UPDATE) : bấm vào 1 dòng
//   • Xóa (DELETE) : nút thùng rác ở mỗi dòng
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DrinkService _service = DrinkService();
  final AuthService _auth = AuthService();
  late Future<List<Drink>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getDrinks();
  }

  // Tải lại danh sách (sau khi thêm/sửa/xóa, hoặc kéo refresh).
  void _reload() {
    setState(() => _future = _service.getDrinks());
  }

  // Mở form THÊM; nếu lưu thành công thì tải lại.
  Future<void> _openAdd() async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const DrinkFormScreen()),
    );
    if (changed == true) _reload();
  }

  // Mở form SỬA.
  Future<void> _openEdit(Drink d) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DrinkFormScreen(drink: d)),
    );
    if (changed == true) _reload();
  }

  // XÓA (hỏi xác nhận trước cho an toàn).
  Future<void> _delete(Drink d) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xóa món?'),
        content: Text('Bạn chắc muốn xóa "${d.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _service.deleteDrink(d.id!);
      _reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Trà Sữa 🧋'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Đăng xuất',
            onPressed: () => _auth.signOut(), // AuthGate sẽ tự về Login
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Drink>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }
          final drinks = snapshot.data ?? [];
          if (drinks.isEmpty) {
            return const Center(child: Text('Chưa có món nào. Bấm + để thêm.'));
          }
          return RefreshIndicator(
            onRefresh: () async => _reload(),
            child: ListView.separated(
              itemCount: drinks.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final d = drinks[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.local_cafe)),
                  title: Text(d.name),
                  subtitle: Text(d.description ?? ''),
                  onTap: () => _openEdit(d), // bấm dòng -> SỬA
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${d.price} đ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _delete(d), // XÓA
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
