enum BookingStatus {
  scheduled,
  completed,
  cancelled,
}

extension BookingStatusExtension on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.scheduled:
        return 'Scheduled';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class Booking {
  final String id;
  final String serviceId;
  final String serviceName;
  final DateTime dateTime;
  final String notes;
  final BookingStatus status;

  const Booking({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.dateTime,
    required this.notes,
    required this.status,
  });

  Booking copyWith({
    String? id,
    String? serviceId,
    String? serviceName,
    DateTime? dateTime,
    String? notes,
    BookingStatus? status,
  }) {
    return Booking(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      serviceName: serviceName ?? this.serviceName,
      dateTime: dateTime ?? this.dateTime,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }
}
