import 'package:flutter/material.dart';
import '../screens/passenger_info_screen.dart';

class SeatController {
  String? selectedSeat;
  int seatFee = 0;

  // Logic tính tiền khi chọn ghế
  void handleSeatSelection(String code, VoidCallback updateUI) {
    // Nếu ghế đã chọn rồi thì không làm gì (hoặc có thể bỏ chọn tùy bạn)
    selectedSeat = code;

    // Logic phụ thu: A và F là 50k, còn lại 20k
    seatFee = (code.contains('A') || code.contains('F')) ? 50000 : 20000;

    // Gọi hàm cập nhật giao diện bên View
    updateUI();
  }

  int getFinalTotal(int basePrice) {
    return basePrice + seatFee;
  }

  // Chức năng chuyển trang Tiếp tục
  void goToPassengerInfo(BuildContext context, int finalPrice) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // TRUYỀN GIÁ TIỀN VÀO ĐÂY VÀ XÓA CHỮ 'const'
        builder: (context) => PassengerInfoScreen(totalPrice: finalPrice),
      ),
    );
  }

  // Chức năng Quay lại (Dùng pop thay vì push)
  void goBack(BuildContext context) {
    Navigator.pop(context);
  }
}
