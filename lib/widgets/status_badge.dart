import 'package:flutter/material.dart';
import 'package:rimir_services_repairs_app/models/booking_model.dart';

class StatusBadge extends StatelessWidget {
  final BookingStatus status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    IconData icon;

    switch (status) {
      case BookingStatus.scheduled:
        backgroundColor = const Color(0xFFFFE7B3);
        textColor = const Color(0xFF7A4A00);
        icon = Icons.schedule_rounded;
        break;
      case BookingStatus.completed:
        backgroundColor = const Color(0xFFD6F5DD);
        textColor = const Color(0xFF1B5E20);
        icon = Icons.check_circle_rounded;
        break;
      case BookingStatus.cancelled:
        backgroundColor = const Color(0xFFF8D7DA);
        textColor = const Color(0xFF842029);
        icon = Icons.cancel_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: textColor,
          ),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

