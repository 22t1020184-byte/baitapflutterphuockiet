import 'package:flutter/material.dart';

class TimKiemDiaDiem extends StatelessWidget {
  const TimKiemDiaDiem({super.key});

  // 1. Đã sửa danh sách ảnh thành đường dẫn local (asset)
  final List<String> savedPlacesImageUrls = const [
    'anh/anh1.jpg',
    'anh/anh2.jpg',
    'anh/anh3.jpg',
    'anh/anh4.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 20),

              const Text(
                'Welcome,',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const Text(
                'Phuoc Kiet',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 25),

              _buildSearchBar(),
              const SizedBox(height: 30),

              const Text(
                'Saved Places',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 15),

              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15.0,
                    mainAxisSpacing: 15.0,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: savedPlacesImageUrls.length,
                  itemBuilder: (context, index) {
                    return _buildPlaceCard(savedPlacesImageUrls[index]);
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: TextStyle(color: Colors.grey[500]),
          prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
        ),
      ),
    );
  }

  Widget _buildPlaceCard(String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15.0),
        // 2. Đổi từ Image.network sang Image.asset để hiển thị ảnh local
        child: Image.asset(
          imageUrl,
          fit: BoxFit.cover,
          // Image.asset tải rất nhanh nên thường không cần loadingBuilder
          errorBuilder: (context, error, stackTrace) =>
              const Center(child: Icon(Icons.error, color: Colors.red)),
        ),
      ),
    );
  }
}