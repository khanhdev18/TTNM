import 'package:flutter/material.dart';
import '../widgets/common_bottom_nav.dart';

class BoardingPassScreen extends StatelessWidget {
  const BoardingPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      // 1. Header Gradient với nút Quay lại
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
          // Nền Gradient phía sau
          _buildHeaderGradient(),
          // Nội dung chính
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "Thẻ lên máy bay",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildBoardingCard(),
                  const SizedBox(height: 25),
                  _buildActionButtons(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      // Thanh điều hướng dưới cùng, đang chọn tab "Vé của tôi" (index 1)
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  Widget _buildHeaderGradient() {
    return Container(
      height: 250,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }

  // --- WIDGET THẺ BOARDING PASS CHÍNH ---
  Widget _buildBoardingCard() {
    return Container(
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
        children: [
          // Phần đầu vé màu xanh gradient: BOARDING PASS
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3B5BDB), Color(0xFF7B61FF)],
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "BOARDING PASS",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "Vietnam Airlines",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
                const Icon(Icons.flight_takeoff, color: Colors.white, size: 30),
              ],
            ),
          ),

          // Phần thân vé trắng chứa thông tin
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Thông tin hành khách & Mã đặt chỗ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoCol("HÀNH KHÁCH", "NGUYEN VAN A"),
                    _infoCol(
                      "MÃ ĐẶT CHỖ",
                      "VN2026ABC",
                      align: CrossAxisAlignment.end,
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                // Lộ trình TỪ SGN -> HAN ĐẾN
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoCol("TỪ", "SGN", sub: "Tân Sơn Nhất"),
                    _infoCol(
                      "ĐẾN",
                      "HAN",
                      sub: "Nội Bài",
                      align: CrossAxisAlignment.end,
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Divider(color: Color(0xFFF1F1F1), thickness: 1.5),
                ),
                // Chi tiết Giờ, Cổng, Ghế nổi bật
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoCol("NGÀY", "25 APR"),
                    _infoCol("GIỜ", "06:00"),
                    _infoCol("CỔNG", "A12"),
                    _infoCol(
                      "GHẾ",
                      "12A",
                      align: CrossAxisAlignment.end,
                      valueColor: const Color(0xFF2344D1),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                // QR Code
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.qr_code_2,
                    size: 120,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Xuất trình thẻ này tại cổng lên máy bay",
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- CÁC NÚT BẤM DƯỚI CÙNG ---
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _outlineBtn("Tải xuống", Icons.file_download_outlined, () {}),
        ),
        const SizedBox(width: 15),
        Expanded(child: _outlineBtn("Chia sẻ", Icons.share_outlined, () {})),
      ],
    );
  }

  // --- CÁC HÀM TRỢ GIÚP GIAO DIỆN (HELPERS) ---
  Widget _infoCol(
    String title,
    String value, {
    String? sub,
    CrossAxisAlignment align = CrossAxisAlignment.start,
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black45,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: valueColor ?? Colors.black87,
          ),
        ),
        if (sub != null)
          Text(
            sub,
            style: const TextStyle(color: Colors.black54, fontSize: 11),
          ),
      ],
    );
  }

  Widget _outlineBtn(String text, IconData icon, VoidCallback onPress) {
    return OutlinedButton.icon(
      onPressed: onPress,
      icon: Icon(icon, size: 18),
      label: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        foregroundColor: Colors.black87,
        side: const BorderSide(color: Colors.black12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
