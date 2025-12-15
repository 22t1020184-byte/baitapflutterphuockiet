import 'package:flutter/material.dart';

class classroom extends StatelessWidget {
  const classroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      appBar: AppBar(
        title: const Text("Danh sách môn học"),
        backgroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          CourseCard(
            title: "XML và ứng dụng - Nhóm 1",
            code: "2025-2026.1.TIN4583.001",
            students: 58,
            gradient: [Color(0xFF37474F), Color(0xFF263238)],
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các thiết bị di động",
            code: "2025-2026.1.TIN4403.006",
            students: 55,
            gradient: [Color(0xFF5D4037), Color(0xFF3E2723)],
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các thiết bị di động",
            code: "2025-2026.1.TIN4403.004",
            students: 50,
            gradient: [Color(0xFF1E88E5), Color(0xFF0D47A1)],
          ),
        ],
      ),
    );
  }
}

/* =========================
   Widget Card gộp chung file
   ========================= */
class CourseCard extends StatelessWidget {
  final String title;
  final String code;
  final int students;
  final List<Color> gradient;

  const CourseCard({
    super.key,
    required this.title,
    required this.code,
    required this.students,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  code,
                  style: const TextStyle(color: Colors.white70),
                ),
                Text(
                  "$students học viên",
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.white),
        ],
      ),
    );
  }
}