import 'package:flutter/material.dart';
import '../widgets/common_bottom_nav.dart';
import 'home_screen.dart';
import 'help_support_screen.dart';

class RefundStatusScreen extends StatelessWidget {
  const RefundStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 120,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          label: const Text(
            "Quay lại",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
      body: Stack(
        children: [
          _buildHeaderGradient(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 25),
                    child: Text(
                      "Trạng thái hoàn tiền\nMã đặt chỗ: VJ2026DEF",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                  _buildStatusBanner(),
                  const SizedBox(height: 20),
                  _buildDetailCard(),
                  const SizedBox(height: 20),
                  _buildTimelineCard(),
                  const SizedBox(height: 20),

                  // TRUYỀN CONTEXT VÀO HÀM ĐỂ NÚT BẤM HOẠT ĐỘNG
                  _buildSupportCard(context),
                  const SizedBox(height: 30),

                  // TRUYỀN CONTEXT VÀO HÀM ĐỂ NÚT BẤM HOẠT ĐỘNG
                  _buildHomeButton(context),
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

  Widget _buildHeaderGradient() {
    return Container(
      height: 220,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }

  // --- 1. BANNER TRẠNG THÁI MÀU VÀNG ---
  Widget _buildStatusBanner() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD966).withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.access_time_filled, color: Colors.white, size: 50),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Đang xử lý",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Yêu cầu hoàn tiền của bạn đang được xử lý",
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. CHI TIẾT HOÀN TIỀN ---
  Widget _buildDetailCard() {
    return _whiteCard(
      title: "Chi tiết hoàn tiền",
      child: Column(
        children: [
          _rowInfo("Mã giao dịch", "REF20260421001"),
          _rowInfo("Ngày yêu cầu", "21/04/2026"),
          _rowInfo(
            "Số tiền hoàn",
            "1,080,000đ",
            valueColor: const Color(0xFF2344D1),
            isBold: true,
          ),
          _rowInfo("Phương thức", "Thẻ tín dụng **** 3456"),
          _rowInfo("Thời gian dự kiến", "7-14 ngày làm việc"),
        ],
      ),
    );
  }

  // --- 3. TIẾN TRÌNH XỬ LÝ (TIMELINE) ---
  Widget _buildTimelineCard() {
    return _whiteCard(
      title: "Tiến trình xử lý",
      child: Column(
        children: [
          _timelineItem(
            "Yêu cầu hủy vé",
            "21/04/2026 14:30",
            isCompleted: true,
            isFirst: true,
          ),
          _timelineItem(
            "Xác nhận hủy vé",
            "21/04/2026 14:35",
            isCompleted: true,
          ),
          _timelineItem(
            "Đang xử lý hoàn tiền",
            "21/04/2026 15:00",
            isCurrent: true,
          ),
          _timelineItem(
            "Hoàn tiền thành công",
            "Dự kiến 28/04/2026",
            isLast: true,
          ),
        ],
      ),
    );
  }

  // --- 4. CẦN HỖ TRỢ? (HÀM NHẬN VÀO BUILD CONTEXT) ---
  Widget _buildSupportCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0FE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Cần hỗ trợ?",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 5),
          const Text(
            "Nếu có thắc mắc về hoàn tiền, vui lòng liên hệ bộ phận hỗ trợ",
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                // CHUYỂN TRANG HOẠT ĐỘNG VÌ ĐÃ CÓ CONTEXT
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HelpSupportScreen(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF2344D1)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Liên hệ hỗ trợ",
                style: TextStyle(
                  color: Color(0xFF2344D1),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 5. NÚT VỀ TRANG CHỦ (HÀM NHẬN VÀO BUILD CONTEXT) ---
  Widget _buildHomeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8E33FF),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          "Về trang chủ",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // --- HELPERS WIDGETS ---
  Widget _whiteCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _rowInfo(
    String label,
    String value, {
    Color? valueColor,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: valueColor ?? Colors.black87,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineItem(
    String title,
    String subtitle, {
    bool isCompleted = false,
    bool isCurrent = false,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: isCompleted
                    ? Colors.green
                    : (isCurrent ? Colors.orange : Colors.grey[300]),
                shape: BoxShape.circle,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? Colors.green : Colors.grey[300],
              ),
          ],
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: isCurrent ? Colors.black : Colors.black54,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.black38, fontSize: 12),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}
