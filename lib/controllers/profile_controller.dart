class ProfileController {
  // Chứa dữ liệu mặc định ban đầu
  static String name = "Nguyễn Văn A";
  static String email = "nguyenvana@email.com";
  static String phone = "0912345678";

  // Hàm để cập nhật dữ liệu mới
  static void updateProfile(String newName, String newEmail, String newPhone) {
    name = newName;
    email = newEmail;
    phone = newPhone;
  }
}
