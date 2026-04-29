import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/seat_controller.dart';

class SeatSelectionScreen extends StatefulWidget {
  final String ticketClass;
  final int totalPrice;

  const SeatSelectionScreen({
    super.key,
    required this.ticketClass,
    required this.totalPrice,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  // Khởi tạo Controller chứa toàn bộ chức năng
  final SeatController _controller = SeatController();

  @override
  Widget build(BuildContext context) {
    bool isBusiness = widget.ticketClass == "Thương gia";
    int finalTotal = _controller.getFinalTotal(widget.totalPrice);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          _buildGradientHeader(context),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 80),
                _buildLegend(),
                Expanded(child: _buildAirplaneFrame(isBusiness)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomCheckout(finalTotal),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildGradientHeader(BuildContext context) {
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
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                // SỬA LỖI Ở ĐÂY: Gọi hàm goBack (Navigator.pop)
                onPressed: () => _controller.goBack(context),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  "Chọn chỗ ngồi (${widget.ticketClass})",
                  style: const TextStyle(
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

  Widget _buildAirplaneFrame(bool isBusiness) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(100)),
        border: Border.all(color: Colors.black12, width: 2),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(100)),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              const Text(
                "ĐẦU MÁY BAY",
                style: TextStyle(
                  color: Colors.black26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              isBusiness ? _buildLayout(6, 2, 40) : _buildLayout(12, 3, 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLayout(int rows, int seatsInGroup, double aisleWidth) {
    return Column(
      children: List.generate(
        rows,
        (r) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                seatsInGroup,
                (s) => _seatItem("${r + 1}${String.fromCharCode(65 + s)}"),
              ),
              SizedBox(width: aisleWidth),
              ...List.generate(
                seatsInGroup,
                (s) => _seatItem(
                  "${r + 1}${String.fromCharCode(65 + seatsInGroup + s)}",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _seatItem(String code) {
    bool isSelected = _controller.selectedSeat == code;
    bool isBooked = ["1A", "3C"].contains(code);

    return GestureDetector(
      onTap: () => isBooked
          ? null
          : _controller.handleSeatSelection(code, () => setState(() {})),
      child: Container(
        margin: const EdgeInsets.all(4),
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: isBooked
              ? Colors.black12
              : (isSelected ? const Color(0xFF9136FF) : Colors.white),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : Colors.blueAccent.withOpacity(0.3),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          code,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isBooked
                ? Colors.black26
                : (isSelected ? Colors.white : Colors.blueAccent),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomCheckout(int total) {
    return Container(
      padding: const EdgeInsets.all(25),
      color: Colors.white,
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _controller.selectedSeat != null
                      ? "Ghế ${_controller.selectedSeat}"
                      : "Chưa chọn",
                  style: const TextStyle(fontSize: 13),
                ),
                Text(
                  "${NumberFormat('#,###').format(total)}đ",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Color(0xFF2344D1),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _controller.selectedSeat == null
                  ? null
                  : () {
                      // 1. Tính tổng tiền cuối cùng (Giá vé + Phí ghế)
                      int finalTotal = _controller.getFinalTotal(
                        widget.totalPrice,
                      );

                      // 2. Gọi hàm chuyển trang và truyền tổng tiền vào
                      _controller.goToPassengerInfo(context, finalTotal);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6B4BFF),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "Tiếp tục",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Chú thích (Legend) giữ nguyên như cũ...
  Widget _buildLegend() {
    /* Giữ nguyên code cũ của bạn */
    return const SizedBox();
  }
}
