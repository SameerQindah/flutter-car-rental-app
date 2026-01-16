import 'package:flutter/material.dart';
import '../../../models/booking.dart';


class EmployeeBookingDetailsScreen extends StatefulWidget {
  final Booking booking;

  const EmployeeBookingDetailsScreen({
    super.key,
    required this.booking,
  });

  @override
  State<EmployeeBookingDetailsScreen> createState() =>
      _EmployeeBookingDetailsScreenState();
}

class _EmployeeBookingDetailsScreenState
    extends State<EmployeeBookingDetailsScreen> {
  late BookingStatus status;

  @override
  void initState() {
    super.initState();
    status = widget.booking.status;
  }

  Color _statusColor() {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.active:
        return Colors.blue;
      case BookingStatus.completed:
        return Colors.green;
    }
  }

  String _statusText() {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.active:
        return 'Active';
      case BookingStatus.completed:
        return 'Completed';
    }
  }

  void _checkIn() {
    setState(() {
      status = BookingStatus.active;
    });
  }

  void _checkOut() {
    setState(() {
      status = BookingStatus.completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoTile('Car', widget.booking.carName),
            _infoTile('Customer', widget.booking.customerName),
            _infoTile('Date', widget.booking.date),
            const SizedBox(height: 16),

            Row(
              children: [
                const Text(
                  'Status:',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(
                    _statusText(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: _statusColor(),
                ),
              ],
            ),

            const Spacer(),

            if (status == BookingStatus.pending)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _checkIn,
                  child: const Text('Check-in'),
                ),
              ),

            if (status == BookingStatus.active)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _checkOut,
                  child: const Text('Check-out'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            '$title: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}



