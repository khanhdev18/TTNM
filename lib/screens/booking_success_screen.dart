import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/booking_success_controller.dart';
import 'my_tickets_screen.dart';
import '../widgets/common_bottom_nav.dart';

class BookingSuccessScreen extends StatelessWidget {
  final int totalPrice;

  // Khởi tạo Controller
  final BookingSuccessController _logic = BookingSuccessController();

  BookingSuccessScreen({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      // 1. Dùng AppBar trong suốt để nút Quay lại hoạt động 100%
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () => _logic.goBack(context),
        ),
      ),
      body: Stack(
        children: [
          // 2. Nền Gradient phía sau kèm theo Text (Không bị đè nữa)
          _buildHeaderBackground(context),

          // 3. Nội dung thẻ trắng (Được đẩy xuống 140px để chừa chỗ cho Header)
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: 140,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              child: Column(
                children: [
                  _buildMainTicketCard(),
                  const SizedBox(height: 25),
                  _buildActionButtons(context),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  // --- WIDGET: HEADER GRADIENT CHỨA CHỮ ---
  Widget _buildHeaderBackground(BuildContext context) {
    return Container(
      height: 300, // Đủ cao để bao phủ phía sau thẻ trắng
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: const [
            // Thêm một chút khoảng trống để bù cho cái AppBar ở trên
            SizedBox(height: 10),
            Text(
              "Đặt vé thành công",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Text(
              "Mã đặt chỗ của bạn",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            SizedBox(height: 5),
            Text(
              "VN2026ABC",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: THẺ CHI TIẾT CHUYẾN BAY ---
  Widget _buildMainTicketCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Chi tiết chuyến bay",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 25),

          // Row Hãng bay
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.flight_takeoff,
                    color: Color(0xFF2344D1),
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Vietnam Airlines",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "VN101",
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Đã xác nhận",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 1, color: Color(0xFFF1F1F1)),
          ),

          // Lộ trình SGN - HAN
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _routePoint("06:00", "25/04/2026", "SGN", "Tân Sơn Nhất"),
              Column(
                children: [
                  const Text(
                    "2h 15m",
                    style: TextStyle(color: Colors.black45, fontSize: 12),
                  ),
                  const SizedBox(height: 5),
                  Container(width: 60, height: 1, color: Colors.black26),
                ],
              ),
              _routePoint(
                "08:15",
                "25/04/2026",
                "HAN",
                "Nội Bài",
                align: CrossAxisAlignment.end,
              ),
            ],
          ),
          const SizedBox(height: 30),

          // Khung Thông tin hành khách
          _buildInfoBox(
            title: "Thông tin hành khách",
            content: "NGUYEN VAN A • Phổ thông • Ghế 12A",
          ),
          const SizedBox(height: 20),

          // Khung Thông tin thanh toán
          _buildPaymentBox(),
        ],
      ),
    );
  }

  // --- CÁC WIDGET PHỤ TRỢ (HELPERS) ---
  Widget _routePoint(
    String time,
    String date,
    String code,
    String city, {
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Text(date, style: const TextStyle(color: Colors.black54, fontSize: 11)),
        const SizedBox(height: 5),
        Text(
          code,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(city, style: const TextStyle(color: Colors.black54, fontSize: 11)),
      ],
    );
  }

  Widget _buildInfoBox({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFF1F1F1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(color: Colors.black87, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFF1F1F1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Thông tin thanh toán",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Tổng thanh toán",
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              Text(
                "${NumberFormat('#,###').format(totalPrice)}đ",
                style: const TextStyle(
                  color: Color(0xFF2344D1),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Trạng thái",
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              Text(
                "Đã thanh toán",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _logic.onDownload(context),
            icon: const Icon(Icons.file_download_outlined, size: 18),
            label: const Text(
              "Tải về",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              foregroundColor: Colors.black87,
              side: const BorderSide(color: Colors.black12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _logic.onShare(context),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: const Text(
              "Chia sẻ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              foregroundColor: Colors.black87,
              side: const BorderSide(color: Colors.black12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF2344D1),
      unselectedItemColor: Colors.black54, // Màu xám cho các nút chưa chọn
      onTap: (index) {
        if (index == 0) {
          // Bấm vào Trang chủ (Index 0) -> Xóa các màn hình trước và về Home
          _logic.goHome(context);
        } else if (index == 1) {
          // Bấm vào Vé của tôi (Index 1) -> Mở trang danh sách vé
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyTicketsScreen()),
          );
        }
        // Các index 2 (Ưu đãi) và 3 (Tôi) Khanh có thể làm tương tự sau này
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: "Trang chủ",
        ),
        BottomNavigationBarItem(
          // Đổi lại icon cho giống ảnh thiết kế của bạn
          icon: Icon(Icons.confirmation_number_outlined),
          label: "Vé của tôi",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer_outlined),
          label: "Ưu đãi",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Tôi"),
      ],
    );
  }
}
