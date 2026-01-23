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
// New imports
import '../presentation/cart/cart_page.dart';
import '../presentation/checkout/checkout_page.dart';
import '../presentation/lab/lab_test_booking_page.dart';
import '../presentation/about_us/about_us_page.dart';
import '../presentation/contact/contact_page.dart';
import '../presentation/features/features_page.dart';
// Legal Pages
import '../presentation/legal/legal_pages.dart';
import '../presentation/invoice/invoice_page.dart';
// Feature Pages
import '../presentation/doctor_appointment/doctor_appointment_page.dart';
import '../presentation/nurse_appointment/nurse_appointment_page.dart';
import '../presentation/ambulance/ambulance_page.dart';
import '../presentation/notifications/notifications_page.dart';
import '../presentation/pharmacy/pharmacy_page.dart';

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

  // New route names
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String bookLabTest = '/book-lab-test';
  static const String aboutUs = '/about-us';
  static const String contactUs = '/contact-us';
  static const String features = '/features';

  // Feature route names
  static const String doctorAppointment = '/doctor-appointment';
  static const String nurseAppointment = '/nurse-appointment';
  static const String ambulance = '/ambulance';
  static const String notifications = '/notifications';
  static const String pharmacy = '/pharmacy';

  // Legal & Utility Routes
  static const String privacyPolicy = '/privacy-policy';
  static const String termsOfService = '/terms-of-service';
  static const String refundPolicy = '/refund-policy';
  static const String shippingPolicy = '/shipping-policy';
  static const String invoice = '/invoice';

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

    // New routes
    cart: (context) => const CartPage(),
    checkout: (context) => const CheckoutPage(),
    bookLabTest: (context) => const LabTestBookingPage(),
    aboutUs: (context) => const AboutUsPage(),
    contactUs: (context) => const ContactPage(),
    features: (context) => const FeaturesPage(),

    // Feature routes
    doctorAppointment: (context) => const DoctorAppointmentPage(),
    nurseAppointment: (context) => const NurseAppointmentPage(),
    ambulance: (context) => const AmbulancePage(),
    notifications: (context) => const NotificationsPage(),
    pharmacy: (context) => const PharmacyPage(),

    // Legal & Utility Routes
    privacyPolicy: (context) => const PrivacyPolicyPage(),
    termsOfService: (context) => const TermsOfServicePage(),
    refundPolicy: (context) => const RefundPolicyPage(),
    shippingPolicy: (context) => const ShippingPolicyPage(),
    invoice: (context) => const InvoicePage(),
  };
}
