import 'package:carcirus/routes/router.dart';
import 'package:carcirus/utils/theme_app.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aplikasi Driver DO',
      debugShowCheckedModeBanner: false,
      theme: ThemeApp().lightTheme,
      initialRoute: AppRoutes.rent,
      getPages: AppRoutes.pages,
    );
  }
}