class TicketModel {
  final String id; // Dùng để xóa vé
  final String airlineName;
  final String flightCode;
  final String date;
  final String timeFrom;
  final String timeTo;
  final String fromCode;
  final String fromCity;
  final String toCode;
  final String toCity;
  final String seat;
  bool isUpcoming;

  TicketModel({
    required this.id,
    required this.airlineName,
    required this.flightCode,
    required this.date,
    required this.timeFrom,
    required this.timeTo,
    required this.fromCode,
    required this.fromCity,
    required this.toCode,
    required this.toCity,
    required this.seat,
    this.isUpcoming = true,
  });
}

class MyTicketsController {
  static List<TicketModel> myTickets = [];

  static void addNewTicket(TicketModel newTicket) {
    myTickets.insert(0, newTicket);
  }

  // HÀM XÓA VÉ: Để vé "biến mất" khi hủy
  static void removeTicket(String ticketId) {
    myTickets.removeWhere((t) => t.id == ticketId);
  }
}
