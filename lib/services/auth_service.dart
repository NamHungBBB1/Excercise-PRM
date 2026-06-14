import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

// Service xử lý ĐĂNG KÝ / ĐĂNG NHẬP / ĐĂNG XUẤT bằng Supabase Auth.
class AuthService {
  // Đăng ký tài khoản mới bằng email + mật khẩu.
  Future<void> signUp(String email, String password) async {
    await supabase.auth.signUp(email: email, password: password);
  }

  // Đăng nhập.
  Future<void> signIn(String email, String password) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  // Đăng xuất.
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  // Người dùng đang đăng nhập (null nếu chưa đăng nhập).
  User? get currentUser => supabase.auth.currentUser;
}
