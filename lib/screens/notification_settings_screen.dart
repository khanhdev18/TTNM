import 'package:flutter/material.dart';
import '../widgets/common_bottom_nav.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _confirmBooking = true;
  bool _paymentSuccess = true;
  bool _flightUpdate = true;
  bool _specialPromo = true;
  bool _flightReminder = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2344D1),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Cài đặt thông báo",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
                child: Text(
                  "Thông báo Email",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
              _buildSwitchItem(
                "Xác nhận đặt vé",
                _confirmBooking,
                (val) => setState(() => _confirmBooking = val),
              ),
              _buildSwitchItem(
                "Thanh toán thành công",
                _paymentSuccess,
                (val) => setState(() => _paymentSuccess = val),
              ),
              _buildSwitchItem(
                "Cập nhật chuyến bay",
                _flightUpdate,
                (val) => setState(() => _flightUpdate = val),
              ),
              _buildSwitchItem(
                "Khuyến mãi đặc biệt",
                _specialPromo,
                (val) => setState(() => _specialPromo = val),
              ),
              _buildSwitchItem(
                "Nhắc nhở chuyến bay",
                _flightReminder,
                (val) => setState(() => _flightReminder = val),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CommonBottomNav(currentIndex: 3),
    );
  }

  Widget _buildSwitchItem(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontSize: 14)),
        value: value,
        onChanged: onChanged,
        activeColor: Colors.white,
        activeTrackColor: Colors.black,
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: Colors.black26,
      ),
    );
  }
}
