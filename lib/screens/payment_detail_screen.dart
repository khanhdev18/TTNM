import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/payment_detail_controller.dart';

class PaymentDetailScreen extends StatefulWidget {
  final String paymentType;
  final int totalPrice;

  const PaymentDetailScreen({
    super.key,
    required this.paymentType,
    required this.totalPrice,
  });

  @override
  State<PaymentDetailScreen> createState() => _PaymentDetailScreenState();
}

class _PaymentDetailScreenState extends State<PaymentDetailScreen> {
  // Khởi tạo Controller xử lý logic nhập liệu và thanh toán
  final PaymentDetailController _detailLogic = PaymentDetailController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          // 1. Header Gradient với tiêu đề động
          _buildHeader(context),

          // 2. Nội dung cuộn
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: 100,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              child: Column(
                children: [
                  _buildCardForm(), // Form nhập thông tin thẻ
                  const SizedBox(height: 20),
                  _buildPriceBreakdown(), // Bảng chi tiết đơn hàng
                  const SizedBox(height: 35),
                  _buildFinalPayButton(), // Nút Thanh toán cuối cùng
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
      // Bottom Navigation Bar giữ nguyên cho đồng bộ giao diện
      bottomNavigationBar: _buildFakeBottomBar(),
    );
  }

  // --- WIDGET: HEADER GRADIENT ---
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
              onPressed: () {
                // Cách 1: Thử pop bình thường
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
                // Cách 2: Nếu cách 1 không chạy, dùng rootNavigator (Chiêu cuối)
                else {
                  Navigator.of(context, rootNavigator: true).pop();
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Chi tiết thanh toán ${widget.paymentType}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: FORM NHẬP THẺ ---
  Widget _buildCardForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Thông tin thẻ",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 20),
          _inputLabel("Số thẻ"),
          _customTextField(
            _detailLogic.cardNumberController,
            "1234 5678 9012 3456",
          ),
          const SizedBox(height: 15),
          _inputLabel("Tên trên thẻ"),
          _customTextField(_detailLogic.nameController, "NGUYEN VAN A"),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _inputLabel("Ngày hết hạn"),
                    _customTextField(_detailLogic.expiryController, "MM/YY"),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _inputLabel("CVV"),
                    _customTextField(_detailLogic.cvvController, "123"),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSecureBanner(),
        ],
      ),
    );
  }

  // --- WIDGET: CHI TIẾT ĐƠN HÀNG ---
  Widget _buildPriceBreakdown() {
    // Logic tự tính toán để bảng kê nhìn chuyên nghiệp
    int fare = (widget.totalPrice * 0.85).toInt();
    int tax = (widget.totalPrice * 0.10).toInt();
    int serviceFee = widget.totalPrice - fare - tax;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Chi tiết đơn hàng",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 15),
          _summaryRow("Giá vé", fare),
          _summaryRow("Thuế phí", tax),
          _summaryRow("Phí dịch vụ", serviceFee),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Tổng thanh toán",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "${NumberFormat('#,###').format(widget.totalPrice)}đ",
                style: const TextStyle(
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

  // --- CÁC THÀNH PHẦN PHỤ TRỢ (HELPERS) ---

  Widget _inputLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(fontSize: 12, color: Colors.black54),
    ),
  );

  Widget _customTextField(TextEditingController ctrl, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black26, fontSize: 14),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, int amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(
            NumberFormat('#,###').format(amount),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildSecureBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_user_outlined, color: Colors.green, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              "Thanh toán an toàn. Thông tin thẻ của bạn được mã hóa và bảo mật tuyệt đối",
              style: TextStyle(color: Colors.green, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinalPayButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          // Truyền context, loại thanh toán và tổng tiền vào đây
          _detailLogic.confirmPayment(
            context,
            widget.paymentType,
            widget.totalPrice,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6B4BFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          "Thanh toán",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildFakeBottomBar() {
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
