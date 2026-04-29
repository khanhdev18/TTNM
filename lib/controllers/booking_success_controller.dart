import 'package:flutter/material.dart';
import '../screens/e_ticket_screen.dart';

class BookingSuccessController {
  void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  void onDownload(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ETicketScreen()),
    );
  }

  void onShare(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Đang mở tùy chọn chia sẻ..."),
        backgroundColor: Color(0xFF2344D1),
      ),
    );
  }

  void goHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }
}
