import 'package:flutter/material.dart';
import '../screens/booking_success_screen.dart';
import '../controllers/my_tickets_controller.dart';

class PaymentDetailController {
  final cardNumberController = TextEditingController();
  final nameController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();

  void confirmPayment(BuildContext context, String airline, int amount) {
    // 1. Tạo vé mới với đúng Hãng bay được truyền vào
    final newTicket = TicketModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // ID duy nhất
      airlineName: airline, // Đặt Vietjet ra Vietjet, Bamboo ra Bamboo
      flightCode:
          "${airline.substring(0, 2).toUpperCase()}${DateTime.now().millisecond}",
      date: "30/04/2026",
      timeFrom: "06:00",
      timeTo: "08:15",
      fromCode: "SGN",
      fromCity: "Tân Sơn Nhất",
      toCode: "HAN",
      toCity: "Nội Bài",
      seat: "12A",
      isUpcoming: true,
    );

    // 2. Lưu vào danh sách
    MyTicketsController.addNewTicket(newTicket);

    // 3. Chuyển sang màn hình thành công
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => BookingSuccessScreen(totalPrice: amount),
      ),
    );
  }

  void dispose() {
    cardNumberController.dispose();
    nameController.dispose();
    expiryController.dispose();
    cvvController.dispose();
  }
}
