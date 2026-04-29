import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:airline_app/screens/search_results_screen.dart'; // Đảm bảo đã chạy 'flutter pub add intl'

class BookingCard extends StatefulWidget {
  const BookingCard({super.key});

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends State<BookingCard> {
  bool _isRoundTrip = true;
  String _fromCity = "TP Hồ Chí Minh";
  String _toCity = "Thành phố đến";
  DateTime _departureDate = DateTime.now();
  DateTime _returnDate = DateTime.now().add(const Duration(days: 3));
  int _passengers = 1;

  // Hàm chọn ngày thực tế
  Future<void> _pickDate(bool isDeparture) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isDeparture ? _departureDate : _returnDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      helpText: isDeparture ? 'CHỌN NGÀY ĐI' : 'CHỌN NGÀY VỀ',
    );

    if (picked != null) {
      setState(() {
        if (isDeparture) {
          _departureDate = picked;
          if (_returnDate.isBefore(_departureDate)) {
            _returnDate = _departureDate.add(const Duration(days: 1));
          }
        } else {
          _returnDate = picked;
        }
      });
    }
  }

  // Hàm chọn thành phố (BottomSheet)
  void _selectCity(bool isFrom) {
    List<String> cities = [
      "TP Hồ Chí Minh",
      "Hà Nội",
      "Đà Nẵng",
      "Phú Quốc",
      "Bangkok",
      "Singapore",
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            isFrom ? "Điểm đi" : "Điểm đến",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          ...cities.map(
            (city) => ListTile(
              title: Text(city),
              onTap: () {
                setState(() => isFrom ? _fromCity = city : _toCity = city);
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Nút chuyển Khứ hồi / Một chiều
          Row(
            children: [
              _buildTypeTab("Khứ hồi", _isRoundTrip, true),
              const SizedBox(width: 10),
              _buildTypeTab("Một chiều", !_isRoundTrip, false),
            ],
          ),
          const SizedBox(height: 20),

          // Ô nhập Từ/Đến
          _buildInputItem(
            "Từ",
            _fromCity,
            Icons.flight_takeoff,
            () => _selectCity(true),
          ),
          const SizedBox(height: 12),
          _buildInputItem(
            "Đến",
            _toCity,
            Icons.flight_land,
            () => _selectCity(false),
          ),
          const SizedBox(height: 12),

          // Ô chọn Ngày
          Row(
            children: [
              Expanded(
                child: _buildInputItem(
                  "Ngày đi",
                  DateFormat('dd/MM/yyyy').format(_departureDate),
                  Icons.calendar_today,
                  () => _pickDate(true),
                ),
              ),
              if (_isRoundTrip) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInputItem(
                    "Ngày về",
                    DateFormat('dd/MM/yyyy').format(_returnDate),
                    Icons.calendar_month,
                    () => _pickDate(false),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),

          // Ô chọn Số khách
          _buildInputItem(
            "Số hành khách",
            "$_passengers Hành khách",
            Icons.people_outline,
            () {
              setState(() => _passengers < 9 ? _passengers++ : _passengers = 1);
            },
          ),
          const SizedBox(height: 25),

          // Nút Tìm kiếm
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () => _handleSearch(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9136FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "Tìm kiếm chuyến bay",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeTab(String label, bool isSelected, bool value) {
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _isRoundTrip = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2344D1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.transparent : Colors.black12,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputItem(
    String label,
    String value,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: const Color(0xFF2344D1)),
                const SizedBox(width: 10),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultsScreen(
          // Truyền 4 biến dữ liệu này sang trang kết quả
          fromCity: _fromCity,
          toCity: _toCity,
          departureDate: _departureDate,
          passengers: _passengers,
        ),
      ),
    );
  }
}
