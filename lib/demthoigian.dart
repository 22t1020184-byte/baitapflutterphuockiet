import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/services.dart';

class DemThoiGian extends StatefulWidget {
  const DemThoiGian({super.key});

  @override
  State<DemThoiGian> createState() => _DemThoiGianState();
}

class _DemThoiGianState extends State<DemThoiGian> {
  final TextEditingController _inputController = TextEditingController(text: '48');
  Timer? _timer;
  int _secondsRemaining = 48; 
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _updateTime();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _inputController.dispose();
    super.dispose();
  }

 
  String _formatTime(int totalSeconds) {
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Cập nhật _secondsRemaining từ input
  void _updateTime() {
    int? inputSeconds = int.tryParse(_inputController.text);
    if (inputSeconds != null && !_isRunning) {
      setState(() {
        _secondsRemaining = inputSeconds;
      });
    }
  }

  // Bắt đầu/Tiếp tục đếm ngược
  void _startTimer() {
    if (_isRunning || _secondsRemaining <= 0) return;

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
        });
        // Có thể thêm thông báo hoặc rung ở đây
      }
    });
  }

  // Tạm dừng đếm ngược
  void _pauseTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
    });
  }

  // Đặt lại thời gian
  void _resetTimer() {
    _timer?.cancel();
    _updateTime(); // Đặt lại theo giá trị nhập
    setState(() {
      _isRunning = false;
    });
  }

  // Xử lý nút chính (Bắt đầu/Tạm dừng)
  void _handleMainButton() {
    if (_isRunning) {
      _pauseTimer();
    } else {
      _startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⏳ Bộ đếm thời gian', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo[900], // Màu AppBar mới
        elevation: 8,
      ),
      // Thay đổi màu nền chính
      backgroundColor: Colors.blue[50], 
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: <Widget>[
            // Khung nhập số giây
            const Text(
              'Nhập số giây cần đếm:',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _inputController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              enabled: !_isRunning, // Không cho nhập khi đang chạy
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15), // Góc bo tròn mới
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onChanged: (value) => _updateTime(),
            ),
            const SizedBox(height: 50),
            
            // Khung hiển thị thời gian
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25), // Góc bo tròn lớn
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Text(
                _formatTime(_secondsRemaining),
                style: TextStyle(
                  fontSize: 70, 
                  fontWeight: FontWeight.bold,
                  color: _secondsRemaining > 10 ? Colors.indigo : Colors.red, // Thay đổi màu khi còn ít thời gian
                ),
              ),
            ),
            const SizedBox(height: 50),

            // Nút điều khiển
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Nút Dừng / Tiếp tục
                ElevatedButton.icon(
                  onPressed: _handleMainButton,
                  icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(_isRunning ? 'Tạm dừng' : 'Bắt đầu'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.amber[700] : Colors.green[700], // Màu nút động
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(width: 20),
                // Nút Đặt lại
                OutlinedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.restore),
                  label: const Text('Đặt lại'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,
                    side: const BorderSide(color: Colors.black54),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}