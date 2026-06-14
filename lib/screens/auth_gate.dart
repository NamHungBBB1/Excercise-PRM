import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';
import 'home_screen.dart';

// AuthGate = "cổng gác": tự động chọn màn hình phù hợp.
//   • Đã đăng nhập   -> HomeScreen
//   • Chưa đăng nhập -> LoginScreen
// Dùng StreamBuilder để LẮNG NGHE trạng thái đăng nhập thay đổi tức thì
// (đăng nhập xong tự nhảy sang Home, đăng xuất tự về Login).
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Supabase.instance.client.auth;
    return StreamBuilder<AuthState>(
      stream: auth.onAuthStateChange,
      builder: (context, snapshot) {
        // Lấy session hiện tại (phiên đăng nhập). Có session = đã đăng nhập.
        final session = snapshot.data?.session ?? auth.currentSession;
        if (session != null) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
