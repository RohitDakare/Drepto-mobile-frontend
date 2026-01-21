import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'https://api.dreptobiodevices.com';

  // App Controller
  static const String mongoTest = '/mongo-test';
  static const String allNurseMongo = '/Allnurse-mongo';
  static const String allUsers = '/Allusers';
  static const String appointments = '/appointments';
  static const String metrics = '/metrics';

  // Product Controller
  static const String products = '/products';

  // Nurse Controller
  static const String nurseRegister = '/nurse/register';
  static const String nurseLogin = '/nurse/login';
  static const String nurseBase = '/nurse';

  // Authorized Controller
  static const String authorizedRegister = '/authorized/register';
  static const String authorizedLogin = '/authorized/login';
  static const String authorizedBase = '/authorized';

  // Doctor Appointment Controller
  static const String doctorAppointment = '/doctor-appointment';

  // Doctor Time Slot Controller
  static const String doctorTimeslot = '/doctor-timeslot';

  // Doctor Controller
  static const String doctor = '/doctor';

  // Lab Center Controller
  static const String labCenter = '/lab-center';

  // Lab Slot Controller
  static const String labSlot = '/lab-slot';

  // Lab Test Booking Controller
  static const String labTestBooking = '/lab-test-booking';

  // Nurse Appointment Controller
  static const String nurseAppointment = '/nurse-appointment';

  // Nurse Time Slot Controller
  static const String nurseTimeslot = '/nurse-timeslot';

  // User Controller
  static const String userRegister = '/user/register';
  static const String userLogin = '/user/login';
  static const String userBase = '/user';
}
