import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> setupInit() async {
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['urlSupabase'].toString(),
    anonKey: dotenv.env['keySupabase'].toString(),
  );
}
