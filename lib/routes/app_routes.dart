import 'package:flutter/material.dart';
import '../presentation/guest_store_page/guest_store_page.dart';
import '../presentation/nurse_dashboard/nurse_dashboard.dart';
import '../presentation/registration_page/registration_page.dart';
import '../presentation/patient_dashboard/patient_dashboard.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/doctor_dashboard/doctor_dashboard.dart';
import '../presentation/login_page/login_page.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/landing_page/landing_page.dart';

class AppRoutes {
  // Route names
  static const String initial = '/';
  static const String splash = '/splash';
  static const String landing = '/landing';
  static const String guestStore = '/guest-store-page';
  static const String nurseDashboard = '/nurse-dashboard';
  static const String registration = '/registration-page';
  static const String patientDashboard = '/patient-dashboard';
  static const String onboardingFlow = '/onboarding-flow';
  static const String doctorDashboard = '/doctor-dashboard';
  static const String login = '/login-page';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    landing: (context) => const LandingPage(),
    guestStore: (context) => const GuestStorePage(),
    nurseDashboard: (context) => const NurseDashboard(),
    registration: (context) => const RegistrationPage(),
    patientDashboard: (context) => const PatientDashboard(),
    onboardingFlow: (context) => const OnboardingFlow(),
    doctorDashboard: (context) => const DoctorDashboard(),
    login: (context) => const LoginPage(),
  };
}

