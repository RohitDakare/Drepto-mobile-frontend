import 'package:flutter/material.dart';
import '../presentation/guest_store_page/guest_store_page.dart';
import '../presentation/nurse_dashboard/nurse_dashboard.dart';
import '../presentation/registration_page/registration_page.dart';
import '../presentation/patient_dashboard/patient_dashboard.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/doctor_dashboard/doctor_dashboard.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String guestStore = '/guest-store-page';
  static const String nurseDashboard = '/nurse-dashboard';
  static const String registration = '/registration-page';
  static const String patientDashboard = '/patient-dashboard';
  static const String onboardingFlow = '/onboarding-flow';
  static const String doctorDashboard = '/doctor-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const OnboardingFlow(),
    guestStore: (context) => const GuestStorePage(),
    nurseDashboard: (context) => const NurseDashboard(),
    registration: (context) => const RegistrationPage(),
    patientDashboard: (context) => const PatientDashboard(),
    onboardingFlow: (context) => const OnboardingFlow(),
    doctorDashboard: (context) => const DoctorDashboard(),
    // TODO: Add your other routes here
  };
}
