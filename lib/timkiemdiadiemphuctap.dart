import 'package:flutter/material.dart';

// --- Mô phỏng Dữ liệu từ ảnh (Sử dụng đường dẫn ảnh mới) ---
class Accommodation {
  final String name;
  final String imageUrl; // Đã cập nhật để sử dụng đường dẫn mới
  final double rating;
  final int reviews;
  final String distance;
  final String description;
  final double price;

  Accommodation({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.description,
    required this.price,
  });
}

final List<Accommodation> accommodations = [
  Accommodation(
    name: 'aNhill Boutique',
    // Giả sử anh1.jpg là ảnh đầu tiên
    imageUrl: 'anh/anh1.jpg', 
    rating: 9.5,
    reviews: 95,
    distance: '0.6km',
    description: '1 suite riêng tư: 1 giường',
    price: 109,
  ),
  Accommodation(
    name: 'An Nam Hue Boutique',
    // Giả sử anh2.jpg là ảnh thứ hai
    imageUrl: 'anh/anh2.jpg', 
    rating: 9.2,
    reviews: 34,
    distance: '0.9km',
    description: '1 phòng khách sạn: 1 giường',
    price: 20,
  ),
  Accommodation(
    name: 'Huế Jade Hill Villa',
    // Giả sử anh3.jpg là ảnh thứ ba
    imageUrl: 'anh/anh3.jpg', 
    rating: 8.0,
    reviews: 1,
    distance: '1.3km',
    description: '1 biệt thự nguyên căn – 1.000 m²: 4 giường – 3 phòng ngủ – 1 phòng khách – 3 phòng tắm',
    price: 285,
  ),
];

// --- Widget đại diện cho một mục chỗ nghỉ (Đã dùng Image.asset) ---
class AccommodationItem extends StatelessWidget {
  final Accommodation accommodation;

  const AccommodationItem({Key? key, required this.accommodation}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Thay thế Container placeholder bằng widget Image.asset thực tế
    Widget imageWidget = ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        accommodation.imageUrl,
        width: 120,
        height: 120,
        fit: BoxFit.cover, // Đảm bảo ảnh hiển thị đẹp trong khung
        // Có thể thêm errorBuilder nếu cần xử lý lỗi tải ảnh
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          imageWidget,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        accommodation.name,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.favorite_border, size: 20, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      accommodation.rating.toString(),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 4),
                    ...List.generate(5, (index) {
                      return Icon(
                        index < accommodation.rating.floor() ? Icons.star : Icons.star_border,
                        color: Colors.yellow[700],
                        size: 14,
                      );
                    }),
                    const SizedBox(width: 4),
                    Text(
                      '• ${accommodation.reviews} đánh giá',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Text(
                  '• Cách bạn ${accommodation.distance}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  accommodation.description,
                  style: const TextStyle(fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  'US\$${accommodation.price.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const Text(
                  'Đã bao gồm thuế và phí',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Màn hình chính (Không có hàm main()) ---
class TimKiemDiaDiemPhucTap extends StatelessWidget {
  const TimKiemDiaDiemPhucTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100.0),
        child: AppBar(
          backgroundColor: Colors.blue[800],
          elevation: 0,
          flexibleSpace: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.arrow_back, color: Colors.black),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Xung quanh vị trí hiện tại 23 thg 10 – 24 thg 10',
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(44.0),
            child: Padding(
              padding: EdgeInsets.only(bottom: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('757 chỗ nghỉ', style: TextStyle(color: Colors.white)),
                  _FilterButton(icon: Icons.sort, label: 'Sắp xếp'),
                  _FilterButton(icon: Icons.filter_list, label: 'Lọc'),
                  _FilterButton(icon: Icons.map, label: 'Bản đồ'),
                ],
              ),
            ),
          ),
        ),
      ),
      body: ListView.separated(
        itemCount: accommodations.length,
        separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
        itemBuilder: (context, index) {
          return AccommodationItem(accommodation: accommodations[index]);
        },
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FilterButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white, size: 16),
      label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
    );
  }
}