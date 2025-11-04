//import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/views/employee/employee_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lbqdhasdxaxwkeazlwiu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxicWRoYXNkeGF4d2tlYXpsd2l1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIxOTg4MDEsImV4cCI6MjA3Nzc3NDgwMX0.yriT_O63XVKYIoiw0Xdzt9G0j-XJWCqtLVMr2a5kqPo',
  );

  // await dotenv.load(fileName: ".env");
  // print(dotenv.env['urlSupabase']);
  // print(dotenv.env['keySupabase']);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: EmployeeScreen());
  }
}
