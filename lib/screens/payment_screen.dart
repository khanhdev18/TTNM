import 'package:flutter/material.dart';
import '../controllers/payment_controller.dart';
import '../widgets/payment_method_card.dart';
import '../widgets/booking_summary.dart';

class PaymentScreen extends StatefulWidget {
  // 1. "Mở cổng" đón giá tiền từ PassengerController truyền sang
  final int totalPrice;

  const PaymentScreen({
    super.key,
    required this.totalPrice, // 2. Phải có tên tham số ở đây
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // 2. Khởi tạo Controller chứa phần chức năng
  final PaymentController _logic = PaymentController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          _buildHeader(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: 100,
                left: 20,
                right: 20,
                bottom: 30,
              ),
              child: Column(
                children: [
                  _buildPaymentMethodsSection(),
                  const SizedBox(height: 25),
                  // 3. Truyền giá tiền thực tế vào Card Tóm tắt vé
                  BookingSummaryCard(
                    price: widget.totalPrice,
                  ), // Truyền giá vào đây
                  const SizedBox(height: 30),
                  _buildSubmitButton(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildHeader() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 28,
                ),
                // LỆNH QUAY LẠI CHUẨN:
                onPressed: () {
                  _logic.processPayment(context, widget.totalPrice);
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: const Text(
                  "Phương thức thanh toán",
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
      ),
    );
  }

  Widget _buildPaymentMethodsSection() {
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
            "Chọn phương thức thanh toán",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 20),
          ...List.generate(_logic.paymentMethods.length, (index) {
            final method = _logic.paymentMethods[index];
            return PaymentMethodCard(
              title: method['title'],
              subtitle: method['subtitle'],
              icon: method['icon'],
              isSelected: _logic.selectedIndex == index,
              onTap: () => _logic.selectMethod(index, () => setState(() {})),
            );
          }),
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
          onPressed: () => _logic.processPayment(context, widget.totalPrice),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
          ),
          child: const Text(
            "Tiếp tục thanh toán",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
