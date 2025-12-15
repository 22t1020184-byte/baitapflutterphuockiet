
import 'package:flutter/material.dart';
import 'dart:math';


const List<Color> availableColors = [
  Color(0xFF8B0000), 
  Color(0xFF006400), 
  Color(0xFF191970), 
  Color(0xFF800080), 
  Color(0xFFDAA520), 
];

const List<String> colorNames = [
  'Đỏ Đậm',
  'Xanh Đậm',
  'Xanh Navy',
  'Tím',
  'Vàng Đậm',
];

class DoiMau extends StatefulWidget {
  const DoiMau({super.key});

  @override
  State<DoiMau> createState() => _DoiMauState();
}

class _DoiMauState extends State<DoiMau> {
  Color _currentColor = availableColors[0];
  String _currentColorName = colorNames[0];

  void _changeColor() {
    setState(() {
      int currentIndex = availableColors.indexOf(_currentColor);
      // Chuyển sang màu tiếp theo, nếu hết thì quay lại màu đầu tiên
      int nextIndex = (currentIndex + 1) % availableColors.length; 
      
      _currentColor = availableColors[nextIndex];
      _currentColorName = colorNames[nextIndex];
    });
  }

  void _resetColor() {
    setState(() {
      _currentColor = availableColors[0];
      _currentColorName = colorNames[0];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎨 Ứng dụng Đổi Màu Nền', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black87, // Màu AppBar mới
        elevation: 4,
      ),
      // Thay đổi màu nền chính
      backgroundColor: _currentColor,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30.0),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9), // Thay đổi khung giữa
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'MÀU HIỆN TẠI:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 25),
                decoration: BoxDecoration(
                  color: _currentColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Text(
                  _currentColorName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(blurRadius: 2, color: Colors.black54)],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ElevatedButton.icon(
                    onPressed: _changeColor,
                    icon: const Icon(Icons.palette),
                    label: const Text('Đổi màu'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange, // Màu nút mới
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                  const SizedBox(width: 20),
                  OutlinedButton.icon(
                    onPressed: _resetColor,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Đặt lại'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black54),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}