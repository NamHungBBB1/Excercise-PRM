import 'package:supabase_flutter/supabase_flutter.dart';

// Thong tin ket noi toi Supabase (backend cua app tra sua).
// - url           : dia chi project tren cloud.
// - publishableKey: "the ra vao" cong khai, an toan vi da bat RLS o database.
class SupabaseConfig {
  // 🔧 BƯỚC 4: Dán URL project Supabase CỦA BẠN vào đây
  //    (Settings → Data API → Project URL, dạng https://xxxx.supabase.co)
  static const String url = 'https://YOUR_PROJECT_REF.supabase.co';

  // 🔧 BƯỚC 4: Dán Publishable key CỦA BẠN vào đây
  //    (Settings → API Keys → Publishable key, bắt đầu bằng sb_publishable_...)
  static const String publishableKey = 'YOUR_PUBLISHABLE_KEY';
}

// Goi nhanh client Supabase o moi noi: supabase.from('drinks')...
final supabase = Supabase.instance.client;