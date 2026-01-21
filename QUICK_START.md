# Drepto Healthcare App - Quick Start Guide

## 🚀 Getting Started

### Installation
```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run on specific device
flutter run -d chrome        # Web
flutter run -d windows       # Windows
flutter run -d android       # Android
```

## 📱 Application Flow

```
Splash Screen (2s)
    ↓
First Time User? → Onboarding (4 pages) → Landing Page
    ↓
Returning User? → Landing Page
    ↓
Landing Page → Login / Register / Guest
    ↓
Role-Based Dashboard (Patient / Doctor / Nurse)
```

## 🎨 Using Theme Provider

### Toggle Theme
```dart
import 'package:provider/provider.dart';

// In your widget
ElevatedButton(
  onPressed: () {
    Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
  },
  child: Text('Toggle Theme'),
)

// Or using Consumer
Consumer<ThemeProvider>(
  builder: (context, themeProvider, child) {
    return Switch(
      value: themeProvider.isDarkMode,
      onChanged: (_) => themeProvider.toggleTheme(),
    );
  },
)
```

## 🛒 Using Cart Provider

### Add Item to Cart
```dart
import 'package:provider/provider.dart';

final cartProvider = Provider.of<CartProvider>(context, listen: false);

await cartProvider.addItem(
  productId: product.id,
  productName: product.name,
  price: product.price,
  imageUrl: product.images?.first,
  category: product.category,
  quantity: 1,
);
```

### Display Cart Badge
```dart
Consumer<CartProvider>(
  builder: (context, cartProvider, child) {
    return Badge(
      label: Text('${cartProvider.itemCount}'),
      child: Icon(Icons.shopping_cart),
    );
  },
)
```

### Show Cart Total
```dart
Consumer<CartProvider>(
  builder: (context, cartProvider, child) {
    return Text(
      'Total: \$${cartProvider.total.toStringAsFixed(2)}',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  },
)
```

### Update Quantity
```dart
// Increment
await cartProvider.incrementQuantity(productId);

// Decrement
await cartProvider.decrementQuantity(productId);

// Set specific quantity
await cartProvider.updateQuantity(productId, 5);

// Remove item
await cartProvider.removeItem(productId);

// Clear entire cart
await cartProvider.clearCart();
```

## 🌐 Using API Client

### Initialize
```dart
import '../data/api_client.dart';

final apiClient = ApiClient();
```

### Authentication
```dart
// Login and save token
final response = await apiClient.post('/user/login', data: {
  'email': email,
  'password': password,
});

if (response.statusCode == 200) {
  final token = response.data['token'];
  await apiClient.saveToken(token);
  await apiClient.saveUserRole('patient');
}

// Check if authenticated
bool isAuth = await apiClient.isAuthenticated();

// Get current token
String? token = await apiClient.getToken();

// Logout
await apiClient.clearTokens();
```

### Making API Calls
```dart
// GET request
try {
  final response = await apiClient.get('/products');
  final products = (response.data as List)
      .map((json) => Product.fromJson(json))
      .toList();
} on ApiException catch (e) {
  print('Error: ${e.message}');
}

// POST request
final response = await apiClient.post('/doctor-appointment', data: {
  'doctorId': doctorId,
  'date': date,
  'timeSlot': timeSlot,
});

// PUT request
await apiClient.put('/user/$userId', data: {
  'firstName': firstName,
  'lastName': lastName,
});

// DELETE request
await apiClient.delete('/nurse-appointment/$appointmentId');
```

## 📊 Working with Models

### Cart and Orders
```dart
// Create cart item
final cartItem = CartItem(
  productId: '123',
  productName: 'Medicine Name',
  price: 99.99,
  quantity: 2,
);

// Create order from cart
final order = Order.fromCart(
  userId: userId,
  cart: cart,
  deliveryAddress: address,
  paymentMethod: 'Credit Card',
);

// Convert to JSON for API
final orderJson = order.toJson();
```

### Health Records
```dart
// Create health record
final record = HealthRecord(
  userId: userId,
  type: HealthRecordType.prescription,
  title: 'Prescription - Dr. Smith',
  description: 'Antibiotics for infection',
  fileUrl: 'https://...',
  doctorName: 'Dr. John Smith',
  recordDate: DateTime.now(),
);

// Save to API
await apiClient.post('/health-records', data: record.toJson());
```

### Notifications
```dart
// Create notification
final notification = NotificationModel(
  userId: userId,
  type: NotificationType.appointment,
  title: 'Appointment Reminder',
  message: 'Your appointment is tomorrow at 10:00 AM',
  actionUrl: '/appointments/123',
);

// Mark as read
final updatedNotification = notification.copyWith(isRead: true);
```

## 🎯 Navigation

### Navigate to Routes
```dart
// Navigate to login
Navigator.pushNamed(context, AppRoutes.login);

// Navigate to patient dashboard
Navigator.pushNamed(context, AppRoutes.patientDashboard);

// Replace current route
Navigator.pushReplacementNamed(context, AppRoutes.landing);

// Pop to root and push
Navigator.pushNamedAndRemoveUntil(
  context,
  AppRoutes.patientDashboard,
  (route) => false,
);
```

### Pass Data Between Routes
```dart
// Navigate with arguments
Navigator.pushNamed(
  context,
  '/product-details',
  arguments: {'productId': '123'},
);

// Receive arguments
final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
final productId = args['productId'];
```

## 🎨 Using Theme Colors

```dart
// Access theme
final theme = Theme.of(context);

// Use theme colors
Container(
  color: theme.colorScheme.primary,        // #007E85
  child: Text(
    'Hello',
    style: theme.textTheme.headlineMedium?.copyWith(
      color: theme.colorScheme.onPrimary,  // White
    ),
  ),
)

// Common colors
theme.colorScheme.primary          // #007E85 (Teal)
theme.colorScheme.secondary        // #007E85
theme.colorScheme.surface          // #FFFFFF
theme.colorScheme.error            // #DC2626 (Red)
theme.scaffoldBackgroundColor      // #FFFFFF
```

## 📝 Common Patterns

### Loading State
```dart
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool _isLoading = false;
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);
    
    try {
      final response = await ApiClient().get('/products');
      setState(() {
        _products = (response.data as List)
            .map((json) => Product.fromJson(json))
            .toList();
      });
    } catch (e) {
      // Show error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    
    return ListView.builder(
      itemCount: _products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: _products[index]);
      },
    );
  }
}
```

### Error Handling
```dart
try {
  final response = await apiClient.post('/endpoint', data: data);
  // Success
} on ApiException catch (e) {
  // API error with message
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(e.message)),
  );
} catch (e) {
  // Other errors
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('An unexpected error occurred')),
  );
}
```

## 🔐 Secure Storage

### Save Sensitive Data
```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = FlutterSecureStorage();

// Save
await storage.write(key: 'user_id', value: userId);

// Read
String? userId = await storage.read(key: 'user_id');

// Delete
await storage.delete(key: 'user_id');

// Delete all
await storage.deleteAll();
```

## 📱 Responsive Design

### Using Sizer
```dart
import 'package:sizer/sizer.dart';

Container(
  width: 80.w,      // 80% of screen width
  height: 30.h,     // 30% of screen height
  padding: EdgeInsets.all(2.w),
  child: Text(
    'Responsive Text',
    style: TextStyle(fontSize: 12.sp),  // Responsive font size
  ),
)
```

## 🎯 Best Practices

1. **Always use Provider for state management**
   - Don't pass data through constructors when state is needed globally
   - Use `listen: false` when not rebuilding widget

2. **Handle errors gracefully**
   - Always wrap API calls in try-catch
   - Show user-friendly error messages

3. **Use const constructors**
   - Improves performance
   - Reduces rebuilds

4. **Dispose controllers**
   - Always dispose TextEditingController, AnimationController, etc.

5. **Use async/await properly**
   - Don't block UI thread
   - Show loading indicators

6. **Secure sensitive data**
   - Use FlutterSecureStorage for tokens
   - Never store passwords in plain text

---

**Need Help?** Check the `IMPLEMENTATION_SUMMARY.md` for detailed architecture information.
