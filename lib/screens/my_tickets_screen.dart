import 'package:airline_app/screens/ticket_detail_screen.dart';
import 'package:flutter/material.dart';
import '../controllers/my_tickets_controller.dart';
import '../widgets/common_bottom_nav.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  int _selectedTab = 0; // 0: Sắp tới, 1: Đã bay

  @override
  Widget build(BuildContext context) {
    // Lọc danh sách vé theo tab đang chọn
    List<TicketModel> displayTickets = MyTicketsController.myTickets
        .where(
          (ticket) =>
              _selectedTab == 0 ? ticket.isUpcoming : !ticket.isUpcoming,
        )
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          _buildHeader(),
          _buildCustomTabBar(),
          Expanded(
            child: displayTickets.isEmpty
                ? const Center(
                    child: Text(
                      "Chưa có vé nào ở mục này",
                      style: TextStyle(color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemCount: displayTickets.length,
                    itemBuilder: (context, index) {
                      final ticket = displayTickets[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  TicketDetailScreen(ticket: ticket),
                            ),
                          );
                        },
                        child: _buildTicketCard(ticket),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  // --- HEADER MÀU XANH ---
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF2344D1),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Vé của tôi",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Quản lý tất cả vé máy bay",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // --- TAB CHUYỂN ĐỔI (Sắp tới / Đã bay) ---
  Widget _buildCustomTabBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Expanded(
              child: _tabButton(
                "Sắp tới (${MyTicketsController.myTickets.where((t) => t.isUpcoming).length})",
                0,
              ),
            ),
            Expanded(
              child: _tabButton(
                "Đã bay (${MyTicketsController.myTickets.where((t) => !t.isUpcoming).length})",
                1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    bool isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black12, blurRadius: 4)]
              : [],
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black87 : Colors.black54,
          ),
        ),
      ),
    );
  }

  // --- THẺ VÉ (TICKET CARD) ---
  Widget _buildTicketCard(TicketModel ticket) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Dòng 1: Hãng bay & Trạng thái đen
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.flight_takeoff,
                    color: Color(0xFF2344D1),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Vietnam Airlines",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        ticket.flightCode,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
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
          const SizedBox(height: 20),

          // Dòng 2: Thời gian & Lộ trình
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _timeCol(
                ticket.timeFrom,
                ticket.date,
                ticket.fromCode,
                ticket.fromCity,
              ),
              const Text(
                "2h 15m",
                style: TextStyle(color: Colors.black45, fontSize: 12),
              ),
              _timeCol(
                ticket.timeTo,
                ticket.date,
                ticket.toCode,
                ticket.toCity,
                align: CrossAxisAlignment.end,
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Dòng 3: Số ghế & Nút Xem chi tiết
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Ghế ${ticket.seat}",
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
              const SizedBox(width: 15),
              GestureDetector(
                onTap: () {
                  // Khanh có thể thêm lệnh chuyển sang màn hình Chi tiết vé ở đây
                },
                child: Row(
                  children: const [
                    Text(
                      "Xem chi tiết",
                      style: TextStyle(
                        color: Color(0xFF2344D1),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: Color(0xFF2344D1),
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeCol(
    String time,
    String date,
    String code,
    String city, {
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Text(date, style: const TextStyle(color: Colors.black54, fontSize: 10)),
        const SizedBox(height: 5),
        Text(
          code,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(city, style: const TextStyle(color: Colors.black54, fontSize: 10)),
      ],
    );
  }

  // --- BOTTOM NAV ---
  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 1, // Đang ở tab thứ 2 (Vé của tôi)
      selectedItemColor: const Color(0xFF2344D1),
      onTap: (index) {
        if (index == 0)
          Navigator.popUntil(context, (route) => route.isFirst); // Về trang chủ
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home_filled),
          label: "Trang chủ",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.confirmation_number_outlined),
          activeIcon: Icon(Icons.confirmation_number),
          label: "Vé của tôi",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer_outlined),
          label: "Ưu đãi",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Tôi"),
      ],
    );
  }
}
