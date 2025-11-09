//import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:task_management/core/init_root/init_root.dart';
import 'package:task_management/core/router/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupInit();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.config,
    );
  }
}
