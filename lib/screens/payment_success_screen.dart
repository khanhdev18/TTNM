import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/success_controller.dart';
import 'booking_success_screen.dart'; // Hoặc đường dẫn tương ứng của bạn


class PaymentSuccessScreen extends StatelessWidget {
  final String type; // "tín dụng", "ví điện tử", hoặc "chuyển khoản"
  final int amount;

  PaymentSuccessScreen({super.key, required this.type, required this.amount});

  final SuccessController _logic = SuccessController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          _buildHeader(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildSuccessStatus(),
                  const SizedBox(height: 30),
                  _buildTransactionCard(),
                  const SizedBox(height: 20),
                  _buildEmailNotice(),
                  const SizedBox(height: 40),
                  _buildButtons(context),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header Gradient
  Widget _buildHeader() {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.only(top: 50),
      child: const Text(
        "Xác nhận thanh toán",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // 2. Icon Check và Trạng thái
  Widget _buildSuccessStatus() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: const CircleAvatar(
            radius: 35,
            backgroundColor: Color(0xFF5ED19E),
            child: Icon(Icons.check, color: Colors.white, size: 40),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Thanh toán $type\nthành công!",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Đang xử lý đặt vé của bạn...",
          style: TextStyle(color: Colors.black45, fontSize: 13),
        ),
      ],
    );
  }

  // 3. Khung chi tiết Giao dịch
  Widget _buildTransactionCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _rowInfo("Mã giao dịch", _logic.generateTransactionID()),
          _rowInfo("Thời gian", _logic.getCurrentTime()),
          _rowInfo("Số tiền", "${NumberFormat('#,###').format(amount)}đ"),
          _rowInfo("Phương thức", "Thẻ $type **** 3456"),
        ],
      ),
    );
  }

  Widget _rowInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black45, fontSize: 13),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // 4. Thông báo Email (Màu xanh nhạt)
  Widget _buildEmailNotice() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFFF),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFC0D5FF)),
      ),
      child: const Row(
        children: [
          Icon(Icons.mail_outline, color: Color(0xFF2344D1)),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Kiểm tra email của bạn",
                  style: TextStyle(
                    color: Color(0xFF2344D1),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  "Vé điện tử và biên lai đã được gửi đến email của bạn",
                  style: TextStyle(color: Colors.black54, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 5. Nút bấm
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        // SỬA CHỖ NÀY: Thêm lệnh Navigator.push vào trong ngoặc nhọn
        _gradientButton("Xem chi tiết thanh toán", () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingSuccessScreen(totalPrice: amount), 
            ),
          );
        }),
        const SizedBox(height: 15),
        // Nút xem biên lai giữ nguyên để quay về trang chủ
        _outlineButton("Xem biên lai", () => _logic.goToHome(context)),
      ],
    );
  }

  Widget _gradientButton(String text, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _outlineButton(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.black12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF2344D1),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: "Trang chủ",
        ),
        BottomNavigationBarItem(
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
