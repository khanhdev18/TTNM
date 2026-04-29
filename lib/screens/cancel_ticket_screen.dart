import 'package:airline_app/screens/refund_status_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/common_bottom_nav.dart';

class CancelTicketScreen extends StatefulWidget {
  const CancelTicketScreen({super.key});

  @override
  State<CancelTicketScreen> createState() => _CancelTicketScreenState();
}

class _CancelTicketScreenState extends State<CancelTicketScreen> {
  bool _isAgreed = false; // Trạng thái checkbox đồng ý chính sách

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
                      "Hủy vé\nMã đặt chỗ: VJ2026DEF",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                  _buildWarningBox(),
                  const SizedBox(height: 15),
                  _buildFlightInfoCard(),
                  const SizedBox(height: 15),
                  _buildRefundDetailCard(),
                  const SizedBox(height: 15),
                  _buildCheckboxPolicy(),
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

  Widget _buildHeaderGradient() {
    return Container(
      height: 220,
      decoration: const BoxDecoration(
        color: Color(0xFF2344D1),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
    );
  }

  // --- 1. KHUNG CẢNH BÁO MÀU ĐỎ ---
  Widget _buildWarningBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.red.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20),
              SizedBox(width: 10),
              Text(
                "Lưu ý khi hủy vé",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _bulletPoint("Vé sẽ bị hủy ngay lập tức và không thể hoàn tác."),
          _bulletPoint(
            "Phí hủy vé sẽ được tính theo điều khoản của hãng hàng không.",
          ),
          _bulletPoint("Tiền hoàn lại hiện từ 7-14 ngày làm việc."),
        ],
      ),
    );
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, left: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "• ",
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. THÔNG TIN CHUYẾN BAY ---
  Widget _buildFlightInfoCard() {
    return _cardWrapper(
      "Thông tin chuyến bay",
      Column(
        children: [
          _rowInfo("Chuyến bay", "Vietnam Airlines VN101"),
          _rowInfo("Tuyến", "SGN - HAN"),
          _rowInfo("Ngày bay", "25/04/2026 06:00"),
          _rowInfo("Hành khách", "NGUYEN VAN A"),
        ],
      ),
    );
  }

  // --- 3. CHI TIẾT HOÀN TIỀN ---
  Widget _buildRefundDetailCard() {
    return _cardWrapper(
      "Chi tiết hoàn tiền",
      Column(
        children: [
          _rowInfo("Tổng thanh toán", "1,430,000"),
          _rowInfo("Phí hủy vé", "-300,000", valueColor: Colors.red),
          _rowInfo("Phí xử lý", "-50,000", valueColor: Colors.red),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Số tiền hoàn lại",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "1,080,000đ",
                style: TextStyle(
                  color: Color(0xFF2344D1),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- 4. CHECKBOX ĐỒNG Ý ---
  Widget _buildCheckboxPolicy() {
    return Row(
      children: [
        Checkbox(
          value: _isAgreed,
          onChanged: (val) => setState(() => _isAgreed = val!),
          activeColor: Colors.black,
        ),
        const Expanded(
          child: Text(
            "Tôi đã đọc và đồng ý với chính sách hủy vé. Tôi hiểu rằng hành động này không thể hoàn tác.",
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  // --- 5. BỘ NÚT BẤM (QUAY LẠI & XÁC NHẬN) ---
  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: Colors.black12),
            ),
            child: const Text(
              "Quay lại",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              if (_isAgreed) {
                // CHUYỂN NGAY SANG TRANG TRẠNG THÁI HOÀN TIỀN
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RefundStatusScreen(),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Vui lòng tích đồng ý với chính sách hủy vé"),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Xác nhận hủy vé",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // HELPER WIDGETS
  Widget _cardWrapper(String title, Widget child) {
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
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget _rowInfo(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Thông báo"),
        content: const Text(
          "Yêu cầu hủy vé của bạn đã được gửi thành công. Vui lòng kiểm tra email.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
