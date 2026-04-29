import 'package:flutter/material.dart';
import '../widgets/booking_card.dart'; // Quan trọng: Phải đúng đường dẫn này
import 'my_tickets_screen.dart';
import '../widgets/common_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          // Nền xanh Header
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF2344D1),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),
          // Nội dung chính
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(25, 30, 25, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Xin chào",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Bạn muốn bay đến đâu hôm nay?",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  const BookingCard(), // Gọi Widget đã tách từ file khác
                  _buildPopularSection(),
                  const SizedBox(
                    height: 100,
                  ), // Khoảng trống để cuộn không bị vướng BottomBar
                ],
              ),
            ),
          ),
        ],
      ),
      // Truyền context vào hàm BottomBar để có thể chuyển trang
      bottomNavigationBar: const CommonBottomNav(currentIndex: 0),
    );
  }

  Widget _buildPopularSection() {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Điểm đến phổ biến",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 1.2,
            children: [
              _card("Hà Nội", "1.280k", Icons.account_balance),
              _card("Đà Nẵng", "908k", Icons.beach_access),
              _card("Bangkok", "1.500k", Icons.temple_buddhist),
              _card("Singapore", "1.200k", Icons.location_city),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card(String city, String price, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const Spacer(),
          Text(city, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(
            "Từ $price",
            style: const TextStyle(
              color: Color(0xFF2344D1),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Hàm xây dựng Bottom Navigation Bar hoàn chỉnh
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0, // Icon Trang chủ sẽ sáng lên
        selectedItemColor: const Color(0xFF2344D1),
        unselectedItemColor: Colors.black45,
        onTap: (index) {
          if (index == 0) {
            // Ở trang chủ rồi thì không làm gì cả
            return;
          } else if (index == 1) {
            // Chuyển sang trang Vé của tôi
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MyTicketsScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_filled),
            label: "Trang chủ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            activeIcon: Icon(Icons.confirmation_number),
            label: "Vé của tôi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer_outlined),
            label: "Ưu đãi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Tôi",
          ),
        ],
      ),
    );
  }
}
