import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import '../core/app_export.dart';
import '../widgets/custom_error_widget.dart';
import '../core/providers/theme_provider.dart';
import '../core/providers/cart_provider.dart';
import '../core/providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  // 🚨 CRITICAL: Suppress Flutter web keyboard viewport errors
  if (kIsWeb) {
    FlutterError.onError = (FlutterErrorDetails details) {
      // Filter out the keyboard viewport negative insets error
      final exception = details.exception.toString();
      if (exception.contains('_viewInsets.isNonNegative') ||
          exception.contains('ViewInsets cannot be negative')) {
        // Silently ignore this known Flutter web keyboard issue
        if (kDebugMode) {
          print('Suppressed keyboard viewport error (known Flutter web issue)');
        }
        return;
      }
      // Show other errors normally
      FlutterError.presentError(details);
    };
  }

  // 🚨 CRITICAL: Custom error handling - DO NOT REMOVE
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return CustomErrorWidget(errorDetails: details);
  };

  // 🚨 CRITICAL: Device orientation lock - DO NOT REMOVE
  Future.wait([
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]),
  ]).then((value) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return Sizer(
            builder: (context, orientation, screenType) {
              return MaterialApp(
                title: 'Drepto Healthcare',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeProvider.themeMode,
                debugShowCheckedModeBanner: false,
                routes: AppRoutes.routes,
                initialRoute: AppRoutes.initial,
              );
            },
          );
        },
      ),
    );
  }
}
