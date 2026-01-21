# Troubleshooting Guide

## Common Issues and Solutions

### 1. ViewInsets Negative Error (Flutter Web)

**Error Message:**
```
Assertion failed: org-dartlang-sdk:///lib/_engine/engine/window.dart:337:7
_viewInsets.isNonNegative
"ViewInsets cannot be negative. This is usually caused by an incorrect 
physicalSize calculation when the keyboard is being dismissed."
```

**Cause:**
This is a known issue in Flutter web engine when the virtual keyboard is dismissed. It occurs during the keyboard animation when viewport calculations temporarily produce negative values.

**Solutions:**

#### Quick Fix (Temporary):
1. **Hot Restart** (not hot reload):
   - Press `R` in the terminal where `flutter run` is running
   - Or press `Ctrl+C` and run `flutter run` again

2. **Refresh the browser**:
   - Press `F5` or `Ctrl+R` in your browser

#### Permanent Fix (Code-based):

Add this to your `main.dart` before `runApp()`:

```dart
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Suppress Flutter web keyboard errors
  if (kIsWeb) {
    FlutterError.onError = (FlutterErrorDetails details) {
      // Filter out the keyboard viewport error
      if (details.exception.toString().contains('_viewInsets.isNonNegative')) {
        // Ignore this specific error
        return;
      }
      // Log other errors normally
      FlutterError.presentError(details);
    };
  }
  
  await dotenv.load(fileName: ".env");
  
  // ... rest of your code
}
```

#### Best Practice (Avoid the issue):

1. **Unfocus text fields before navigation:**
```dart
// Before navigating to a new page
FocusScope.of(context).unfocus();
Navigator.pushNamed(context, '/next-page');
```

2. **Add tap to dismiss keyboard:**
```dart
GestureDetector(
  onTap: () => FocusScope.of(context).unfocus(),
  child: Scaffold(
    // Your scaffold content
  ),
)
```

3. **Use `resizeToAvoidBottomInset: false` for specific pages:**
```dart
Scaffold(
  resizeToAvoidBottomInset: false, // Prevents layout shift
  body: YourContent(),
)
```

---

### 2. Provider Not Found Error

**Error Message:**
```
Error: Could not find the correct Provider<ThemeProvider> above this Widget
```

**Solution:**
Make sure you're accessing the provider within the `MultiProvider` widget tree:

```dart
// ✅ Correct - inside MultiProvider tree
Consumer<ThemeProvider>(
  builder: (context, themeProvider, child) {
    return Text('Theme: ${themeProvider.isDarkMode}');
  },
)

// ❌ Wrong - outside MultiProvider tree
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // This will fail because Provider is not yet available
    final theme = Provider.of<ThemeProvider>(context);
    return MultiProvider(...);
  }
}
```

---

### 3. API Connection Issues

**Error Message:**
```
DioException: Connection timeout
```

**Solutions:**

1. **Check your .env file:**
```env
BASE_URL=http://api.dreptobiodevices.com
```

2. **Verify network connectivity:**
```dart
import 'package:connectivity_plus/connectivity_plus.dart';

final connectivityResult = await Connectivity().checkConnectivity();
if (connectivityResult == ConnectivityResult.none) {
  print('No internet connection');
}
```

3. **Check CORS for web:**
If running on web, ensure the backend allows CORS from your domain.

---

### 4. Secure Storage Issues (iOS/Android)

**Error Message:**
```
PlatformException: Failed to read secure storage
```

**Solution:**

For iOS, add to `ios/Runner/Info.plist`:
```xml
<key>NSFaceIDUsageDescription</key>
<string>We need to access secure storage</string>
```

For Android, the minimum SDK version should be 18+. Check `android/app/build.gradle`:
```gradle
minSdkVersion 21
```

---

### 5. Image Loading Issues

**Error Message:**
```
Failed to load network image
```

**Solutions:**

1. **For web, add to `web/index.html`:**
```html
<head>
  <meta http-equiv="Content-Security-Policy" 
        content="img-src 'self' data: https: http:;">
</head>
```

2. **Use CachedNetworkImage with error handling:**
```dart
CachedNetworkImage(
  imageUrl: imageUrl,
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

---

### 6. Hot Reload Not Working

**Solutions:**

1. **Use Hot Restart instead:**
   - Press `R` in terminal (capital R for restart)
   - Or `Ctrl+Shift+F5` in VS Code

2. **If still not working:**
   - Stop the app (`Ctrl+C`)
   - Run `flutter clean`
   - Run `flutter pub get`
   - Run `flutter run` again

---

### 7. Build Errors After Adding Dependencies

**Solution:**

```bash
# Clean the build
flutter clean

# Get dependencies
flutter pub get

# For iOS (if on Mac)
cd ios && pod install && cd ..

# Run again
flutter run
```

---

### 8. State Not Updating

**Common Causes:**

1. **Forgot to call `notifyListeners()`:**
```dart
// ❌ Wrong
void updateValue(String value) {
  _value = value;
  // Missing notifyListeners()!
}

// ✅ Correct
void updateValue(String value) {
  _value = value;
  notifyListeners(); // This triggers rebuild
}
```

2. **Using `listen: false` when you need updates:**
```dart
// ❌ Won't rebuild on changes
final provider = Provider.of<CartProvider>(context, listen: false);

// ✅ Will rebuild on changes
final provider = Provider.of<CartProvider>(context);
// Or use Consumer widget
```

---

### 9. Navigation Issues

**Error Message:**
```
Navigator operation requested with a context that does not include a Navigator
```

**Solution:**

Use `Navigator.of(context, rootNavigator: true)` or ensure you're using the correct context:

```dart
// ✅ Correct - using Builder to get correct context
Scaffold(
  body: Builder(
    builder: (context) {
      return ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/next-page');
        },
        child: Text('Navigate'),
      );
    },
  ),
)
```

---

### 10. Performance Issues

**Solutions:**

1. **Use `const` constructors:**
```dart
// ✅ Better performance
const Text('Hello')

// ❌ Creates new widget every rebuild
Text('Hello')
```

2. **Avoid rebuilding entire tree:**
```dart
// ✅ Only rebuilds what's needed
Consumer<CartProvider>(
  builder: (context, cart, child) {
    return Text('Items: ${cart.itemCount}');
  },
)

// ❌ Rebuilds everything
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return EntirePageWidget(); // Rebuilds entire page!
  }
}
```

3. **Use `ListView.builder` for long lists:**
```dart
// ✅ Lazy loading
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// ❌ Loads all items at once
ListView(
  children: items.map((item) => ItemWidget(item)).toList(),
)
```

---

## Debugging Tips

### Enable Debug Logging

Add to `main.dart`:
```dart
void main() {
  // Enable debug logging
  if (kDebugMode) {
    print('Debug mode enabled');
  }
  
  runApp(MyApp());
}
```

### Check API Responses

In `ApiClient`, the `LogInterceptor` is already enabled. Check console for:
- Request URL
- Request body
- Response status
- Response body

### Use Flutter DevTools

```bash
# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

Then open the URL shown in your browser to:
- Inspect widget tree
- Monitor performance
- Debug network calls
- Check memory usage

---

## Platform-Specific Issues

### Web
- **CORS errors**: Backend must allow your domain
- **Keyboard issues**: Use workarounds mentioned above
- **File upload**: Use `dart:html` for web-specific file picking

### Android
- **Cleartext traffic**: Add to `AndroidManifest.xml`:
```xml
<application
    android:usesCleartextTraffic="true">
```

### iOS
- **HTTP requests blocked**: Add to `Info.plist`:
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

---

## Getting Help

1. **Check Flutter documentation**: https://docs.flutter.dev
2. **Search GitHub issues**: https://github.com/flutter/flutter/issues
3. **Stack Overflow**: Tag questions with `flutter`
4. **Flutter Discord**: https://discord.gg/flutter

---

**Last Updated**: January 21, 2026
