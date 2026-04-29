import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../screens/seat_selection_screen.dart';
import '../widgets/common_bottom_nav.dart';

class FlightDetailsScreen extends StatefulWidget {
  // 1. Khai báo các "ngăn chứa" để nhận dữ liệu
  final String airline;
  final String flightCode;
  final String depTime;
  final String arrTime;
  final String duration;
  final int basePrice;
  final Color airlineColor;

  const FlightDetailsScreen({
    super.key,
    required this.airline,
    required this.flightCode,
    required this.depTime,
    required this.arrTime,
    required this.duration,
    required this.basePrice,
    required this.airlineColor,
  });

  @override
  State<FlightDetailsScreen> createState() => _FlightDetailsScreenState();
}

class _FlightDetailsScreenState extends State<FlightDetailsScreen> {
  int _currentIndex = 0;
  int _selectedTicketIndex = 0;

  // Biến này sẽ được khởi tạo dựa trên giá gốc nhận được
  late List<Map<String, dynamic>> _ticketClasses;

  @override
  void initState() {
    super.initState();
    // 2. Tính toán giá vé dựa trên widget.basePrice nhận từ SearchResultsScreen
    _ticketClasses = [
      {
        "name": "Phổ thông",
        "price": widget.basePrice,
        "baggage": "Hành lý ký gửi 20kg",
        "features": ["Hoàn vé có phí", "Đổi vé có phí"],
      },
      {
        "name": "Phổ thông đặc biệt",
        "price": widget.basePrice + 600000, // Đắt hơn 600k
        "baggage": "Hành lý ký gửi 30kg",
        "features": ["Hoàn vé có phí", "Đổi vé có phí", "Chọn chỗ ngồi"],
      },
      {
        "name": "Thương gia",
        "price": widget.basePrice * 3, // Gấp 3 lần vé thường
        "baggage": "Hành lý ký gửi 40kg",
        "features": ["Phòng chờ VIP", "Ưu tiên lên máy bay", "Ghế rộng rãi"],
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      extendBody: true,
      body: Stack(
        children: [
          _buildGradientHeader(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 120),
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 180),
                child: Column(
                  children: [
                    _buildFlightCard(),
                    const SizedBox(height: 20),
                    _buildTicketClassSection(),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: _buildPriceBar(context),
          ),
        ],
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  Widget _buildGradientHeader() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Quay lại",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, top: 5),
                child: Text(
                  "Chi tiết: ${widget.airline}", // Hiển thị tên hãng động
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

  Widget _buildFlightCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.flight_takeoff,
                    color: widget.airlineColor,
                  ), // Màu động
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.airline,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        widget.flightCode,
                        style: const TextStyle(
                          color: Colors.black45,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "Bay thẳng",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _timeCol(widget.depTime, "SGN - Tân\nSơn Nhất"),
              _durationCol(),
              _timeCol(widget.arrTime, "HAN - Nội\nBài"),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 10),
          const Text(
            "Dịch vụ trên chuyến bay",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(child: _serviceItem(Icons.wifi, "WiFi miễn phí")),
              Expanded(child: _serviceItem(Icons.local_cafe, "Đồ uống")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeCol(String time, String location) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        Text(
          location,
          style: const TextStyle(color: Colors.black54, fontSize: 11),
        ),
      ],
    );
  }

  Widget _durationCol() {
    return Column(
      children: [
        Text(
          widget.duration,
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
        Container(
          width: 60,
          height: 1,
          color: Colors.black26,
          margin: const EdgeInsets.symmetric(vertical: 5),
        ),
      ],
    );
  }

  Widget _serviceItem(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.blueAccent),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildTicketClassSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hạng vé",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 15),
          ...List.generate(
            _ticketClasses.length,
            (index) => _buildTicketClassCard(index),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketClassCard(int index) {
    final ticket = _ticketClasses[index];
    final isSelected = _selectedTicketIndex == index;
    final priceFormatted = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: 'đ',
    ).format(ticket["price"]);

    return GestureDetector(
      onTap: () => setState(() => _selectedTicketIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF9136FF) : Colors.black12,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket["name"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  priceFormatted,
                  style: const TextStyle(
                    color: Color(0xFF2344D1),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              ticket["baggage"],
              style: const TextStyle(color: Colors.black45, fontSize: 11),
            ),
            const SizedBox(height: 10),
            ...ticket["features"]
                .map<Widget>(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Colors.green, size: 14),
                        const SizedBox(width: 8),
                        Text(
                          feature,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceBar(BuildContext context) {
    int currentPrice = _ticketClasses[_selectedTicketIndex]["price"];
    String priceFormatted = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: 'đ',
    ).format(currentPrice);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Tổng giá",
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
              Text(
                priceFormatted,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SeatSelectionScreen(
                    ticketClass: _ticketClasses[_selectedTicketIndex]["name"],
                    totalPrice: currentPrice,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6B4BFF),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text(
              "Tiếp tục",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2344D1),
        unselectedItemColor: Colors.black38,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Trang chủ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            label: "Vé của tôi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer_outlined),
            label: "Ưu đãi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Tôi",
          ),
        ],
      ),
    );
  }
}
