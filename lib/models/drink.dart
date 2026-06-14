// Model = khuôn dữ liệu cho 1 món trà sữa, khớp với bảng `drinks` trên Supabase.
class Drink {
  final int? id; // id do database tự sinh (khi thêm mới thì để null).
  final String name; // tên món
  final int price; // giá (VND)
  final String? description; // mô tả (có thể bỏ trống)
  final String? imageUrl; // link ảnh (có thể bỏ trống)

  Drink({
    this.id,
    required this.name,
    required this.price,
    this.description,
    this.imageUrl,
  });

  // Từ 1 dòng dữ liệu (Map) Supabase trả về -> đổi thành đối tượng Drink.
  factory Drink.fromMap(Map<String, dynamic> map) {
    return Drink(
      id: map['id'] as int?,
      name: map['name'] as String,
      price: map['price'] as int,
      description: map['description'] as String?,
      imageUrl: map['image_url'] as String?,
    );
  }

  // Từ Drink -> Map để gửi lên Supabase (khi Thêm / Sửa).
  // Không gửi 'id' và 'created_at' vì database tự lo.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'description': description,
      'image_url': imageUrl,
    };
  }
}
