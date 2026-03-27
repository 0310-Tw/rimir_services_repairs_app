import 'package:rimir_services_repairs_app/models/booking_model.dart';
import '../models/service_model.dart';

class MockData {
  static List<ServiceModel> services() {
    return const [
      ServiceModel(
        id: 'srv1',
        name: 'Plumbing Repairs',
        shortDescription:
            'Leak fixes, clogged drains, and household plumbing support.',
        fullDescription:
            'Residents can request assistance for leaking pipes, blocked sinks, faulty taps, and other common non-emergency plumbing problems. This service is designed to provide practical and reliable repair support to households across the municipality.',
        price: 10500,
        estimatedDurationMinutes: 90,
        isAvailable: true,
      ),
      ServiceModel(
        id: 'srv2',
        name: 'Electrical Inspections',
        shortDescription:
            'Routine safety checks for switches, outlets, and wiring.',
        fullDescription:
            'This service provides a structured inspection of visible electrical fittings such as switches, outlets, breakers, and accessible wiring points. It helps identify safety concerns early and improves household electrical reliability.',
        price: 12000,
        estimatedDurationMinutes: 75,
        isAvailable: true,
      ),
      ServiceModel(
        id: 'srv3',
        name: 'Waste Collection Request',
        shortDescription:
            'Special pickup for bulky waste or excess household refuse.',
        fullDescription:
            'Residents can request a special collection for bulky household items, yard waste, or extra refuse outside the normal collection schedule. This service supports proper disposal and cleaner communities.',
        price: 3000,
        estimatedDurationMinutes: 45,
        isAvailable: true,
      ),
      ServiceModel(
        id: 'srv4',
        name: 'Home Cleaning Support',
        shortDescription:
            'General support cleaning for qualifying households.',
        fullDescription:
            'This service offers basic home cleaning support for households that need assistance with standard cleaning tasks such as sweeping, wiping surfaces, and general tidying. It is intended to improve living conditions and resident comfort.',
        price: 5000,
        estimatedDurationMinutes: 120,
        isAvailable: true,
      ),
      ServiceModel(
        id: 'srv5',
        name: 'Minor Carpentry Checks',
        shortDescription:
            'Inspection of doors, hinges, fittings, and light woodwork issues.',
        fullDescription:
            'This service covers basic carpentry checks, including loose hinges, unstable handles, minor wooden fixtures, and similar maintenance concerns. It is useful for early intervention before issues become more serious.',
        price: 3900,
        estimatedDurationMinutes: 60,
        isAvailable: false,
      ),
    ];
  }

  static List<Booking> bookings() {
    return [
      Booking(
        id: 'bk1',
        serviceId: 'srv3',
        serviceName: 'Waste Collection Request',
        dateTime: DateTime.now().add(const Duration(days: 2, hours: 2)),
        notes: 'Please collect two old chairs from the front gate.',
        status: BookingStatus.scheduled,
      ),
      Booking(
        id: 'bk2',
        serviceId: 'srv2',
        serviceName: 'Electrical Inspections',
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        notes: 'Inspect flickering light in the kitchen.',
        status: BookingStatus.completed,
      ),
    ];
  }
}