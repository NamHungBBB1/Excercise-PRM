import 'package:flutter/material.dart';
import '../models/drink.dart';
import '../services/drink_service.dart';

// Màn hình THÊM mới HOẶC SỬA 1 món.
//   • Truyền `drink` vào   -> chế độ SỬA (điền sẵn dữ liệu cũ).
//   • Không truyền (null)  -> chế độ THÊM (form trống).
class DrinkFormScreen extends StatefulWidget {
  final Drink? drink;
  const DrinkFormScreen({super.key, this.drink});

  @override
  State<DrinkFormScreen> createState() => _DrinkFormScreenState();
}

class _DrinkFormScreenState extends State<DrinkFormScreen> {
  final _service = DrinkService();
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _loading = false;

  bool get _isEdit => widget.drink != null;

  @override
  void initState() {
    super.initState();
    // Nếu là SỬA -> điền dữ liệu cũ vào các ô.
    if (_isEdit) {
      _nameCtrl.text = widget.drink!.name;
      _priceCtrl.text = widget.drink!.price.toString();
      _descCtrl.text = widget.drink!.description ?? '';
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    final price = int.tryParse(_priceCtrl.text.trim()) ?? 0;
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Vui lòng nhập tên món')));
      return;
    }
    setState(() => _loading = true);
    try {
      final drink = Drink(
        name: name,
        price: price,
        description: _descCtrl.text.trim(),
      );
      if (_isEdit) {
        await _service.updateDrink(widget.drink!.id!, drink); // UPDATE
      } else {
        await _service.addDrink(drink); // CREATE
      }
      // Trả về true để màn hình trước biết "có thay đổi" -> tải lại danh sách.
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Lỗi: $e')));
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Sửa món' : 'Thêm món mới')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Tên món',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Giá (VND)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Mô tả',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _loading ? null : _save,
                child: Text(_loading ? 'Đang lưu...' : 'Lưu'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
