import 'package:flutter/material.dart';
import '../screens/payment_detail_screen.dart';

class PaymentController {
  int selectedIndex = 0;

  void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  final List<Map<String, dynamic>> paymentMethods = [
    {
      "title": "Thẻ tín dụng/Ghi nợ",
      "subtitle": "Visa, Mastercard, JCB",
      "icon": Icons.credit_card_outlined,
    },
    {
      "title": "Ví điện tử",
      "subtitle": "Momo, ZaloPay, VNPay",
      "icon": Icons.phone_android_outlined,
    },
    {
      "title": "Chuyển khoản ngân hàng",
      "subtitle": "Internet Banking",
      "icon": Icons.account_balance_outlined,
    },
  ];

  // 3. Chọn phương thức
  void selectMethod(int index, VoidCallback updateUI) {
    selectedIndex = index;
    updateUI();
  }

  // 4. Chuyển sang trang chi tiết
  void processPayment(BuildContext context, int totalPrice) {
    String typeName = "";
    switch (selectedIndex) {
      case 0:
        typeName = "tín dụng";
        break;
      case 1:
        typeName = "ví điện tử";
        break;
      case 2:
        typeName = "chuyển khoản";
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PaymentDetailScreen(paymentType: typeName, totalPrice: totalPrice),
      ),
    );
  }
}
