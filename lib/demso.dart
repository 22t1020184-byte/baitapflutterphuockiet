
import 'package:flutter/material.dart';

class DemSo extends StatefulWidget {
  const DemSo({super.key});

  @override
  State<DemSo> createState() => _DemSoState();
}

class _DemSoState extends State<DemSo> {
  int _counter = 5;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔢 Ứng dụng Đếm Số', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.amber, // Màu AppBar mới
        elevation: 6,
      ),
      // Thay đổi màu nền chính
      backgroundColor: Colors.blueGrey[50],
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          padding: const EdgeInsets.all(30.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.blueGrey.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Giá trị hiện tại',
                style: TextStyle(fontSize: 20, color: Colors.black54, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              Text(
                '$_counter',
                style: TextStyle(
                  fontSize: 90, // Tăng kích thước chữ
                  fontWeight: FontWeight.w900,
                  color: Colors.blue[900], // Màu chữ mới
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  // Nút Giảm
                  ElevatedButton.icon(
                    onPressed: _decrementCounter,
                    icon: const Icon(Icons.remove),
                    label: const Text('Giảm'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  // Nút Đặt lại
                  TextButton.icon(
                    onPressed: _resetCounter,
                    icon: const Icon(Icons.refresh, color: Colors.grey),
                    label: const Text('Đặt lại', style: TextStyle(color: Colors.grey)),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  // Nút Tăng
                  ElevatedButton.icon(
                    onPressed: _incrementCounter,
                    icon: const Icon(Icons.add),
                    label: const Text('Tăng'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Thanh tiến trình (Progress Indicator)
              LinearProgressIndicator(
                value: (_counter % 10) / 10, // Giả sử hiển thị tiến trình theo modulo 10
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade800),
              ),
            ],
          ),
        ),
      ),
    );
  }
}