import 'package:flutter/material.dart';
import 'contact_screen.dart';
import 'chat_support_screen.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
            ),
          ),
        ),
        title: const Text(
          "Trợ giúp & hỗ trợ",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMenuItem(
                Icons.help_center_outlined,
                "Câu hỏi thường gặp",
                () {},
              ),
              _buildMenuItem(Icons.chat_outlined, "Chat trực tiếp", () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChatSupportScreen()),
                );
              }),
              _buildMenuItem(Icons.mail_outline, "Liên hệ với chúng tôi", () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ContactScreen()),
                );
              }),
              _buildMenuItem(
                Icons.phone_in_talk_outlined,
                "Hotline: 1900 1234",
                () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFE8F0FE),
        child: Icon(icon, color: const Color(0xFF2344D1)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }
}
