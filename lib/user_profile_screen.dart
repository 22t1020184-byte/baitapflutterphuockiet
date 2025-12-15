import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  // Dữ liệu mô phỏng theo ảnh
  final Map<String, dynamic> userData = const {
    'name': 'Emily Johnson',
    'username': 'emilys',
    'email': 'emily.johnson@x.dummyjson.com',
    'age': 29,
    'gender': 'female',
    'phone': '+81 965-431-3024',
    'birth': '1996-5-30',
    'blood_group': 'O-',
    'height': 193.24,
    'weight': 63.16,
    'eye_color': 'Green',
    'ip': '42.48.100.32',
    'mac_address': '47:fa:41:18:ec:eb',
    'university': 'University of Wisconsin--Madison',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Information', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // Avatar
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.teal[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Icon(Icons.person_pin, size: 80, color: Colors.teal),
                ),
              ),
              const SizedBox(height: 15),

              // Thông tin cơ bản
              Text(
                userData['name'],
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                'Username: ${userData['username']}',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Text(
                'Email: ${userData['email']}',
                style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),
              const SizedBox(height: 30),

              // Divider và Tiêu đề chi tiết
              const Divider(thickness: 1),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Detail Infomation',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 10),

              // Danh sách thông tin chi tiết
              _buildDetailRow('Age', userData['age'].toString()),
              _buildDetailRow('Gender', userData['gender']),
              _buildDetailRow('Phone', userData['phone']),
              _buildDetailRow('Birth', userData['birth']),
              _buildDetailRow('Blood group', userData['blood_group']),
              _buildDetailRow('Height', '${userData['height']}'),
              _buildDetailRow('Weight', '${userData['weight']}'),
              _buildDetailRow('EyeColor', userData['eye_color']),
              _buildDetailRow('Ip', userData['ip']),
              _buildDetailRow('MacAddress', userData['mac_address']),
              _buildDetailRow('University', userData['university']),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100, // Cố định chiều rộng cho label
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.black87),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.teal),
            ),
          ),
        ],
      ),
    );
  }
}