import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config/supabase_config.dart';
import 'screens/auth_gate.dart';

Future<void> main() async {
  // Bắt buộc: đảm bảo Flutter sẵn sàng trước khi chạy code bất đồng bộ.
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo kết nối Supabase — chỉ làm 1 lần khi mở app.
  await Supabase.initialize(
    url: SupabaseConfig.url,
    publishableKey: SupabaseConfig.publishableKey,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trà Sữa App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.brown, useMaterial3: true),
      // AuthGate tự quyết định: chưa đăng nhập -> Login, đã đăng nhập -> Home.
      home: const AuthGate(),
    );
  }
}
