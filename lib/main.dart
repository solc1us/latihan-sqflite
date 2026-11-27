import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_sqflite/app_binding.dart';
import 'package:latihan_sqflite/presentation/pages/barang_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Gudang',
      initialBinding: AppBinding(),
      home: const BarangPage(),
    );
  }
}
