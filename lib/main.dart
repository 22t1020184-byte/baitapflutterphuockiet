import 'package:flutter/material.dart';
import 'package:trannguyenphuockiet/loginapi.dart'; // Chứa LoginApiScreen
import 'package:trannguyenphuockiet/classroom.dart'; // Chứa Classroom
import 'package:trannguyenphuockiet/demso.dart'; // Chứa DemSo
import 'package:trannguyenphuockiet/demthoigian.dart'; // Chứa DemThoiGian
import 'package:trannguyenphuockiet/doimau.dart'; // Chứa DoiMau
import 'package:trannguyenphuockiet/login.dart'; // Chứa Login
import 'package:trannguyenphuockiet/register.dart'; // Chứa Register
import 'package:trannguyenphuockiet/timkiemdiadiem.dart'; // Chứa TimKiemDiaDiem
import 'package:trannguyenphuockiet/timkiemdiadiemphuctap.dart'; // Chứa TimKiemDiaDiemPhucTap
import 'package:trannguyenphuockiet/webapi.dart'; // Chứa WebApiScreen

// ===============================================
// HÀM KHỞI CHẠY (BẮT BUỘC)
// ===============================================
void main() {
  runApp(const MyWebApp());
}
// ===============================================


class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Bài Tập Flutter', // Nên thêm title
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const WebMenuPage(),
    );
  }
}

class WebMenuPage extends StatefulWidget {
  const WebMenuPage({super.key});

  @override
  State<WebMenuPage> createState() => _WebMenuPageState();
}

class _WebMenuPageState extends State<WebMenuPage> {
  Widget _currentPage = const Center(
    child: Text(
      'CHỌN BÀI TẬP',
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  );

  void _openPage(Widget page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 
    return Scaffold(
      body: Row(
        children: [
          /// ===== SIDEBAR (LEFT MENU) =====
          Container(
            width: 280,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1E293B), Color(0xFF020617)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Icon(Icons.dashboard, size: 60, color: Colors.cyanAccent),
                const SizedBox(height: 12),
                const Text(
                  'APP BÀI TẬP',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(12),
                    children: [
                      // SỬ DỤNG CLASS ĐÃ IMPORT TRỰC TIẾP
                      _menuCard(Icons.class_, 'Bài 1 – Classroom', const classroom()),
                      _menuCard(Icons.filter_1, 'Bài 2 – Tìm Kiếm Đơn', const TimKiemDiaDiem()),
                      _menuCard(Icons.filter_2, 'Bài 2B – Khách Sạn', const TimKiemDiaDiemPhucTap()),
                      _menuCard(Icons.color_lens, 'Bài 3A – Đổi Màu Nền', const DoiMau()),
                      _menuCard(Icons.calculate, 'Bài 3B – Ứng Dụng Đếm Số', const DemSo()),
                      _menuCard(Icons.schedule, 'Bài 3C – Bộ Đếm Thời Gian', const DemThoiGian()),
                      _menuCard(Icons.login, 'Bài 4A – Login Form', const Login()),
                      _menuCard(Icons.app_registration, 'Bài 4B – Register Form', const Register()),
                      // SỬ DỤNG CLASS CỦA CHÚNG TA
                      _menuCard(Icons.api, 'Bài 5 – Web API Products', const WebApiScreen()),
                      _menuCard(Icons.lock, 'Bài 6 – Login API', const LoginApiScreen()),
                      // Bài 7 (Đã bỏ)
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// ===== CONTENT (RIGHT PANEL) =====
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Card(
                elevation: 8,
                color: const Color(0xFF020617),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: _currentPage, // Hiển thị Widget được chọn
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuCard(IconData icon, String title, Widget page) {
    return InkWell(
      onTap: () => _openPage(page),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF1E293B),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.cyanAccent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 15),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14),
          ],
        ),
      ),
    );
  }
}