import 'package:airline_app/screens/flight_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
//import '../screens/seat_selection_screen.dart'; // Đã gọi màn hình chi tiết vào

class SearchResultsScreen extends StatefulWidget {
  final String fromCity;
  final String toCity;
  final DateTime departureDate;
  final int passengers;

  const SearchResultsScreen({
    super.key,
    required this.fromCity,
    required this.toCity,
    required this.departureDate,
    required this.passengers,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F1F1),
      extendBody: true,
      body: Stack(
        children: [
          _buildHeader(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Column(
                children: [
                  _buildFilterRow(),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      children: [
                        // Chú ý: Ở đây mình đã đổi kiểu dữ liệu của giá tiền thành SỐ (VD: 1200000) để dễ tính toán
                        _buildFlightCard(
                          "Vietnam Airlines",
                          "VN101",
                          "06:00",
                          "08:15",
                          "2h 15m",
                          1200000,
                          12,
                          Colors.blue[700]!,
                        ),
                        _buildFlightCard(
                          "VietJet Air",
                          "VJ201",
                          "09:30",
                          "11:45",
                          "2h 20m",
                          890000,
                          8,
                          Colors.red[600]!,
                        ),
                        _buildFlightCard(
                          "Bamboo Airways",
                          "QH301",
                          "14:00",
                          "16:20",
                          "2h 20m",
                          1050000,
                          15,
                          Colors.green[600]!,
                        ),
                        _buildFlightCard(
                          "Bamboo Airways",
                          "QH301",
                          "14:00",
                          "16:20",
                          "2h 20m",
                          1350000,
                          13,
                          Colors.green[600]!,
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF2344D1),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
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
                    "Kết quả tìm kiếm",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 45),
                child: Text(
                  "${widget.fromCity} ➔ ${widget.toCity}: ${DateFormat('dd/MM/yyyy').format(widget.departureDate)}    ${widget.passengers} hành khách",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Tìm thấy 4 chuyến bay",
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black12),
            ),
            child: const Row(
              children: [
                Text(
                  "Giá thấp nhất",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 5),
                Icon(Icons.keyboard_arrow_down, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Chú ý tham số int price
  Widget _buildFlightCard(
    String airline,
    String flightCode,
    String depTime,
    String arrTime,
    String duration,
    int price,
    int seats,
    Color airlineColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.flight_takeoff, color: airlineColor),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        airline,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        flightCode,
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
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F1F1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "Bay thẳng",
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    depTime,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const Text("SGN", style: TextStyle(color: Colors.black54)),
                ],
              ),
              Column(
                children: [
                  Text(
                    duration,
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                  Container(
                    width: 60,
                    height: 1,
                    color: Colors.black26,
                    margin: const EdgeInsets.symmetric(vertical: 5),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    arrTime,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const Text("HAN", style: TextStyle(color: Colors.black54)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Định dạng lại giá tiền
                  Text(
                    "${NumberFormat('#,###').format(price)}đ",
                    style: const TextStyle(
                      color: Color(0xFF2344D1),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    "Còn $seats chỗ",
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
              ElevatedButton(
                // Sửa dòng này:
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FlightDetailsScreen(
                        // Kiểm tra tên Class cho khớp
                        airline: airline,
                        flightCode: flightCode,
                        depTime: depTime,
                        arrTime: arrTime,
                        duration: duration,
                        basePrice: price,
                        airlineColor: airlineColor,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9136FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  children: [
                    Text(
                      "Chọn chuyến bay",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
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
