import 'package:flutter/material.dart';

class CheckInController {
  // Trạng thái các ô xác nhận
  bool isIdentityVerified = false;
  bool isLuggageRulesUnderstood = false;

  // Quay lại trang trước
  void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  // Xử lý khi bấm Hoàn tất check-in
  void completeCheckIn(BuildContext context) {
    if (isIdentityVerified && isLuggageRulesUnderstood) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Làm thủ tục thành công!"),
          backgroundColor: Colors.green,
        ),
      );
      // Quay về trang chủ sau khi thành công
      Navigator.popUntil(context, (route) => route.isFirst);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Vui lòng xác nhận đầy đủ thông tin để tiếp tục."),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }
}
