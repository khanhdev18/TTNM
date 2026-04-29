import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SuccessController {
  // Tạo mã giao dịch ngẫu nhiên giống trong ảnh
  String generateTransactionID() {
    final random = Random();
    int id = 1000 + random.nextInt(9000);
    String date = DateFormat('yyyyMMdd').format(DateTime.now());
    return "TXN$date$id";
  }

  // Lấy thời gian hiện tại
  String getCurrentTime() {
    return DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now());
  }

  // Quay về trang chủ (Xóa sạch các trang cũ trong bộ nhớ)
  void goToHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }
}
