enum BookingStatus { pending, active, completed }

class Booking {
  final String carName;
  final String customerName;
  final String date;
  final BookingStatus status;

  Booking({
    required this.carName,
    required this.customerName,
    required this.date,
    required this.status,
  });
}
