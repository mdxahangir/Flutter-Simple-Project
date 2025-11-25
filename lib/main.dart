// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invoice_app/controllers/auth_controller.dart';
import 'package:invoice_app/services/storage_service.dart';
import 'package:invoice_app/views/customers_screen.dart';
import 'package:invoice_app/views/login_screen.dart';
import 'app_binding.dart';
import 'app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  print('🚀 Starting app...');
  
  // Initialize StorageService
  await Get.putAsync<StorageService>(() => StorageService().init());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Invoice App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      getPages: AppPages.routes,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<AuthController>(
      builder: (authController) {
        print('🔄 AuthWrapper rebuild - isLoggedIn: ${authController.isLoggedIn}');
        
        if (authController.isLoggedIn) {
          print('✅ User is logged in, showing CustomersScreen');
          return  CustomersScreen();
        } else {
          print('❌ User is not logged in, showing LoginScreen');
          return LoginScreen();
        }
      },
    );
  }
}