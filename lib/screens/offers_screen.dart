import 'package:airline_app/screens/offer_detail_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/common_bottom_nav.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2344D1), Color(0xFF9136FF)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Ưu đãi đặc biệt",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Khám phá các chương trình khuyến mãi",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Thẻ 1: Khuyến mãi nội địa
          _buildOfferCard(
            context: context, // Truyền context vào đây
            title: "Giảm 30% chuyến bay nội địa",
            subtitle: "Áp dụng cho tất cả chuyến bay nội địa từ 1/5 - 31/5",
            discountText: "30% OFF",
            expireDate: "Đến 31/05/2026",
            // DỮ LIỆU ĐỂ HIỂN THỊ Ở TRANG CHI TIẾT
            discountDesc: "Giảm tối đa 500,000đ",
            dateRange: "01/05/2026 - 31/05/2026",
            conditions: [
              "Áp dụng cho tất cả chuyến bay nội địa",
              "Ngày bay từ 1/5 - 31/5/2026",
              "Đặt và thanh toán trước 30/4/2026",
              "Không áp dụng cho vé đã mua",
            ],
          ),

          // Thẻ 2: Flash Sale Bangkok
          _buildOfferCard(
            context: context, // Truyền context vào đây
            title: "Flash Sale Bangkok chỉ 1.5 triệu",
            subtitle: "Vé khứ hồi SGN - BKK, giới hạn 100 vé",
            discountText: "1.5TR OFF",
            expireDate: "Đến 15/05/2026",
            // DỮ LIỆU ĐỂ HIỂN THỊ Ở TRANG CHI TIẾT
            discountDesc: "Giá vé khứ hồi trọn gói chỉ 1,500,000đ",
            dateRange: "10/05/2026 - 15/05/2026",
            conditions: [
              "Chỉ áp dụng chặng bay TP.HCM (SGN) - Bangkok (BKK)",
              "Giới hạn 100 vé đầu tiên",
              "Không áp dụng hoàn/hủy vé",
              "Thanh toán trực tiếp bằng thẻ tín dụng",
            ],
          ),

          // Thẻ 3: Combo Singapore
          _buildOfferCard(
            context: context, // Truyền context vào đây
            title: "Combo vé + khách sạn Singapore",
            subtitle: "Tiết kiệm đến 40% khi đặt combo",
            discountText: "40% OFF",
            expireDate: "Đến 30/06/2026",
            // DỮ LIỆU ĐỂ HIỂN THỊ Ở TRANG CHI TIẾT
            discountDesc: "Giảm ngay 40% trên tổng bill (tối đa 2 triệu)",
            dateRange: "01/05/2026 - 30/06/2026",
            conditions: [
              "Phải đặt cả vé máy bay khứ hồi và khách sạn > 2 đêm",
              "Áp dụng cho khách sạn đối tác tại khu vực Marina Bay",
              "Có thể thay đổi ngày bay (phụ phí 200,000đ)",
              "Chương trình có thể kết thúc sớm nếu hết số lượng ưu đãi",
            ],
          ),
        ],
      ),
      // Tab Ưu đãi ở vị trí index = 2
      bottomNavigationBar: const CommonBottomNav(currentIndex: 2),
    );
  }

  // WIDGET DỰNG THẺ ƯU ĐÃI
  Widget _buildOfferCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String discountText,
    required String expireDate,
    required String discountDesc,
    required String dateRange,
    required List<String> conditions,
  }) {
    return GestureDetector(
      onTap: () {
        // KHI BẤM VÀO THẺ: Truyền chính các dữ liệu này sang trang Chi tiết
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OfferDetailScreen(
              title: title,
              subtitle: subtitle,
              discountText: discountText,
              discountDesc: discountDesc,
              dateRange: dateRange,
              conditions: conditions,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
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
            // Nửa trên: Gradient cam - hồng kèm icon máy bay in chìm
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFF8A00),
                          Color(0xFFE52E71),
                        ], // Cam sang Hồng
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                  // Icon máy bay mờ ở góc phải
                  Positioned(
                    right: -20,
                    top: -10,
                    child: Transform.rotate(
                      angle: 0.8, // Xoay máy bay một góc chéo
                      child: Icon(
                        Icons.flight,
                        size: 110,
                        color: Colors.white.withOpacity(
                          0.15,
                        ), // Làm mờ để in chìm
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Nửa dưới: Nhãn giảm giá và ngày hết hạn
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0E6), // Nền cam nhạt
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      discountText,
                      style: const TextStyle(
                        color: Color(0xFFFF6B00), // Chữ cam đậm
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.black45,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    expireDate,
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
