import 'package:flutter/material.dart';
import '../controllers/passenger_controller.dart';

class PassengerInfoScreen extends StatefulWidget {
  final int totalPrice; // 1. Nhận tổng tiền từ trang Chọn chỗ

  const PassengerInfoScreen({super.key, required this.totalPrice});

  @override
  State<PassengerInfoScreen> createState() => _PassengerInfoScreenState();
}

class _PassengerInfoScreenState extends State<PassengerInfoScreen> {
  // 2. Truyền giá vào Controller để nó mang đi tiếp
  late final PassengerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PassengerController(totalPrice: widget.totalPrice);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          _buildGradientHeader(context),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 100),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildPassengerForm(),
                    const SizedBox(height: 20),
                    _buildContactForm(),
                    const SizedBox(height: 30),
                    _buildSubmitButton(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildGradientHeader(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Thông tin hành khách",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPassengerForm() {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hành khách 1",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _inputLabel("Họ và tên đệm"),
          _customTextField(_controller.firstNameController, "NGUYEN VAN"),
          const SizedBox(height: 15),
          _inputLabel("Tên"),
          _customTextField(_controller.lastNameController, "KHANH"),
          const SizedBox(height: 15),
          _inputLabel("Ngày sinh"),
          _customTextField(_controller.dobController, "18/01/2004"),
        ],
      ),
    );
  }

  Widget _buildContactForm() {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Thông tin liên hệ",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          _inputLabel("Email"),
          _customTextField(
            _controller.emailController,
            "Your@email.com",
            isContact: true,
          ),
          const SizedBox(height: 15),
          _inputLabel("Số điện thoại"),
          _customTextField(
            _controller.phoneController,
            "0987654321",
            isContact: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: ElevatedButton(
          onPressed: () =>
              _controller.handlePayment(context), // Gọi chức năng từ controller
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
          ),
          child: const Text(
            "Tiếp tục thanh toán",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // --- UI HELPERS (Dùng chung) ---

  Widget _cardWrapper({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: child,
    );
  }

  Widget _inputLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: const TextStyle(fontSize: 13)),
  );

  Widget _customTextField(
    TextEditingController ctrl,
    String hint, {
    bool isContact = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: isContact ? const Color(0xFFCDE8FF) : const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(border: InputBorder.none, hintText: hint),
      ),
    );
  }
}
