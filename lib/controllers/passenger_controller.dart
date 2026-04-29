import 'package:flutter/material.dart';
import '../screens/payment_screen.dart'; // Giả sử đây là trang tiếp theo

class PassengerController {
  final int totalPrice; // Ngăn chứa giá tiền
  PassengerController({required this.totalPrice});
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final dobController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  // 1. Kiểm tra Email (định dạng abc@gmail.com)
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // 2. Kiểm tra Ngày sinh (định dạng dd/MM/yyyy)
  bool isValidDOB(String dob) {
    return RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(dob);
  }

  // 3. Hàm xử lý Logic khi bấm "Tiếp tục"
  void handlePayment(BuildContext context) {
    String email = emailController.text.trim();
    String dob = dobController.text.trim();

    // Kiểm tra trống
    if (firstNameController.text.isEmpty || lastNameController.text.isEmpty) {
      _showError(context, "Vui lòng nhập đầy đủ Họ và Tên!");
      return;
    }

    // Kiểm tra định dạng Ngày sinh
    if (!isValidDOB(dob)) {
      _showError(
        context,
        "Ngày sinh phải đúng định dạng dd/MM/yyyy (VD: 18/01/2004)",
      );
      return;
    }

    // Kiểm tra định dạng Email
    if (!isValidEmail(email)) {
      _showError(context, "Email không đúng định dạng (VD: name@email.com)");
      return;
    }

    // Nếu tất cả đều đúng -> Chuyển sang thanh toán
    Navigator.push(
      context,
      MaterialPageRoute(
        // 3. Bây giờ biến totalPrice đã tồn tại trong Controller này
        builder: (context) => PaymentScreen(totalPrice: totalPrice),
      ),
    );
  }

  // Hàm phụ hiển thị thông báo lỗi nhanh
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    dobController.dispose();
    emailController.dispose();
    phoneController.dispose();
  }
}
