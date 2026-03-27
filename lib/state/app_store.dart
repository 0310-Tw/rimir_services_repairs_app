import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:rimir_services_repairs_app/models/booking_model.dart';

import '../data/mock_data.dart';


import '../models/service_model.dart';

class AppStore extends ChangeNotifier {
  AppStore._internal() {
    _services = MockData.services();
    _bookings = MockData.bookings();
  }

  static final AppStore instance = AppStore._internal();

  late List<ServiceModel> _services;
  late List<Booking> _bookings;

  UnmodifiableListView<ServiceModel> get services =>
      UnmodifiableListView(_services);

  List<ServiceModel> get availableServices {
    return _services.where((service) => service.isAvailable).toList();
  }

  List<Booking> get bookings {
    final sorted = List<Booking>.from(_bookings);
    sorted.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return sorted;
  }

  void addBooking({
    required ServiceModel service,
    required DateTime dateTime,
    required String notes,
  }) {
    final booking = Booking(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      serviceId: service.id,
      serviceName: service.name,
      dateTime: dateTime,
      notes: notes.trim(),
      status: BookingStatus.scheduled,
    );

    _bookings.add(booking);
    notifyListeners();
  }

  void cancelBooking(String bookingId) {
    final index = _bookings.indexWhere((booking) => booking.id == bookingId);
    if (index == -1) return;

    final current = _bookings[index];
    if (current.status != BookingStatus.scheduled) return;

    _bookings[index] = current.copyWith(status: BookingStatus.cancelled);
    notifyListeners();
  }

  void addService({
    required String name,
    required String shortDescription,
    required String fullDescription,
    required double price,
    required int estimatedDurationMinutes,
    required bool isAvailable,
  }) {
    _services.add(
      ServiceModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name.trim(),
        shortDescription: shortDescription.trim(),
        fullDescription: fullDescription.trim(),
        price: price,
        estimatedDurationMinutes: estimatedDurationMinutes,
        isAvailable: isAvailable,
      ),
    );

    notifyListeners();
  }

  void updateService(ServiceModel updatedService) {
    final index =
        _services.indexWhere((service) => service.id == updatedService.id);
    if (index == -1) return;

    _services[index] = updatedService;
    notifyListeners();
  }

  void deleteService(String serviceId) {
    _services.removeWhere((service) => service.id == serviceId);
    notifyListeners();
  }
}