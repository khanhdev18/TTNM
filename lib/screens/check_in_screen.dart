import 'package:flutter/material.dart';
import 'boarding_pass_screen.dart'; // ĐẢM BẢO DÒNG NÀY ĐÚNG TÊN FILE
import '../widgets/common_bottom_nav.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  // Logic check-box để tại đây cho nhạy
  bool _isIdentityChecked = false;
  bool _isLuggageChecked = false;

  @override
  Widget build(BuildContext context) {
    // Nút chỉ sáng lên khi cả 2 ô được tích
    bool canSubmit = _isIdentityChecked && _isLuggageChecked;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          _buildHeader(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "Làm thủ tục trực tuyến",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildFlightCard(),
                  const SizedBox(height: 20),
                  _buildPassengerCard(),
                  const SizedBox(height: 20),
                  _buildCheckboxCard(),
                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      // Nút luôn luôn có giá trị (không bao giờ gán null nên không bị mờ)
                      onPressed: () {
                        if (canSubmit) {
                          // Nếu đã tích đủ -> Chuyển trang
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BoardingPassScreen(),
                            ),
                          );
                        } else {
                          // Nếu chưa tích đủ -> Hiện thông báo nhắc nhở (SnackBar)
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Bạn cần tích xác nhận thông tin trước khi hoàn tất!",
                              ),
                              backgroundColor: Colors.orange,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFF8E33FF,
                        ), // Luôn hiện màu tím này
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        "Hoàn tất check in",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 1),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 220,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
        ),
      ),
    );
  }

  Widget _buildFlightCard() {
    return _cardWrapper(
      "Thông tin chuyến bay",
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text(
            "06:00\nSGN",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          Text("2h 15m", style: TextStyle(color: Colors.black38, fontSize: 12)),
          Text(
            "08:15\nHAN",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildPassengerCard() {
    return _cardWrapper(
      "Xác nhận hành khách",
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          "NGUYEN VAN A\nGhế 12A . Phổ thông",
          style: TextStyle(height: 1.5),
        ),
      ),
    );
  }

  Widget _buildCheckboxCard() {
    return _cardWrapper(
      "Xác nhận thông tin",
      Column(
        children: [
          CheckboxListTile(
            value: _isIdentityChecked,
            onChanged: (val) => setState(() => _isIdentityChecked = val!),
            title: const Text(
              "Tôi đã mang theo CMND CCCD Hộ chiếu hợp lệ",
              style: TextStyle(fontSize: 13),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
          CheckboxListTile(
            value: _isLuggageChecked,
            onChanged: (val) => setState(() => _isLuggageChecked = val!),
            title: const Text(
              "Tôi đã hiểu quy định về hành lý",
              style: TextStyle(fontSize: 13),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _cardWrapper(String title, Widget child) {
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
              fontWeight: FontWeight.bold,
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
