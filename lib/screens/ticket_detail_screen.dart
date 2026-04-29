import 'package:airline_app/screens/cancel_ticket_screen.dart';
import 'package:airline_app/screens/check_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/common_bottom_nav.dart';
import '../controllers/my_tickets_controller.dart';
import 'e_ticket_screen.dart';

class TicketDetailScreen extends StatelessWidget {
  final TicketModel ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      // 1. Header xanh đậm với nút Quay lại
      appBar: AppBar(
        backgroundColor: const Color(0xFF2344D1),
        elevation: 0,
        leadingWidth: 100,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          label: const Text("Quay lại", style: TextStyle(color: Colors.white)),
        ),
        centerTitle: true,
        title: const Text(
          "Chi tiết vé",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Text(
              "Mã đặt chỗ: ${ticket.flightCode}",
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildFlightInfoCard(),
            const SizedBox(height: 15),
            _buildPassengerCard(),
            const SizedBox(height: 15),
            _buildPaymentCard(),
            const SizedBox(height: 30),
            _buildActionButtons(context),
          ],
        ),
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  // --- WIDGET THÔNG TIN CHUYẾN BAY ---
  Widget _buildFlightInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.flight_takeoff, color: Color(0xFF2344D1)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Vietnam Airlines",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        ticket.flightCode,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Đã xác nhận",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _timeCol(ticket.timeFrom, ticket.fromCode, ticket.fromCity),
              const Text(
                "2h 15m",
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),
              _timeCol(
                ticket.timeTo,
                ticket.toCode,
                ticket.toCity,
                align: CrossAxisAlignment.end,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- WIDGET THÔNG TIN HÀNH KHÁCH ---
  Widget _buildPassengerCard() {
    return _infoContainer(
      title: "Thông tin hành khách",
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFF1F1F1),
            child: Icon(Icons.person, color: Colors.black),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "NGUYEN VAN A",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "Phổ thông • Ghế ${ticket.seat}",
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- WIDGET THÔNG TIN THANH TOÁN ---
  Widget _buildPaymentCard() {
    return _infoContainer(
      title: "Thông tin thanh toán",
      child: Column(
        children: [
          _rowInfo("Tổng thanh toán", "1,430,000đ", isBoldValue: true),
          _rowInfo("Trạng thái", "Đã thanh toán", valueColor: Colors.green),
          _rowInfo("Phương thức", "Thẻ tín dụng ***3456"),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        // Hàng 1: Vé điện tử & Chia sẻ
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ETicketScreen()),
                ),
                // ... các thuộc tính style ...
                child: const Text(
                  "Vé điện tử",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(child: _outlineBtn("Chia sẻ", () {})),
          ],
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _outlineBtn("Làm thủ tục", () {
                // THÊM LỆNH NÀY VÀO ĐÂY:
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CheckInScreen(),
                  ),
                );
              }),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _outlineBtn("Hủy vé", () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CancelTicketScreen(),
                  ),
                );
              }, color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }

  // --- CÁC HÀM PHỤ TRỢ (HELPERS) ---
  Widget _timeCol(
    String time,
    String code,
    String city, {
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          time,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(code, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(city, style: const TextStyle(color: Colors.black45, fontSize: 12)),
      ],
    );
  }

  Widget _infoContainer({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget _rowInfo(
    String label,
    String value, {
    bool isBoldValue = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBoldValue ? FontWeight.bold : FontWeight.normal,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _outlineBtn(String text, VoidCallback onPress, {Color? color}) {
    return OutlinedButton(
      onPressed: onPress,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        side: BorderSide(color: color ?? Colors.black12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color ?? Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
