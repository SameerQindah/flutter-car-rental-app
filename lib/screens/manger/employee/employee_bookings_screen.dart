import 'package:flutter/material.dart';
import 'employee_booking_details_screen.dart';
import '../../../models/booking.dart';

class EmployeeBookingsScreen extends StatefulWidget {
  const EmployeeBookingsScreen({super.key});

  @override
  State<EmployeeBookingsScreen> createState() =>
      _EmployeeBookingsScreenState();
}

class _EmployeeBookingsScreenState extends State<EmployeeBookingsScreen> {
  final List<Booking> _bookings = [
    Booking(
      carName: 'BMW X5',
      customerName: 'Ahmad',
      date: '12 Jan 2026',
      status: BookingStatus.pending,
    ),
    Booking(
      carName: 'Toyota Corolla',
      customerName: 'Mohammad',
      date: '10 Jan 2026',
      status: BookingStatus.active,
    ),
    Booking(
      carName: 'Kia Picanto',
      customerName: 'Omar',
      date: '8 Jan 2026',
      status: BookingStatus.completed,
    ),
  ];

  Color _statusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.active:
        return Colors.blue;
      case BookingStatus.completed:
        return Colors.green;
    }
  }

  String _statusText(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.active:
        return 'Active';
      case BookingStatus.completed:
        return 'Completed';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Bookings'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _bookings.length,
        itemBuilder: (context, index) {
          final booking = _bookings[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                booking.carName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('Customer: ${booking.customerName}'),
                  Text('Date: ${booking.date}'),
                ],
              ),
              trailing: Text(
                _statusText(booking.status),
                style: TextStyle(
                  color: _statusColor(booking.status),
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EmployeeBookingDetailsScreen(
                      booking: booking,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}


