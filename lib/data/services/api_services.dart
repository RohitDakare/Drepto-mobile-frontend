import '../api_client.dart';
import '../models/models.dart';
import '../../core/api_constants.dart';

/// Authentication Service
/// Handles user login, registration, and authentication state
class AuthService {
  final ApiClient _apiClient = ApiClient();

  /// Register a new patient user
  Future<Map<String, dynamic>> registerPatient({
    required String firstName,
    required String lastName,
    required String email,
    required String mobileNumber,
    required String password,
    required int age,
    required String gender,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.userRegister,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'mobileNumber': int.tryParse(mobileNumber) ?? mobileNumber,
          'password': password,
          'age': age,
          'gender': gender,
          'role': 'patient',
        },
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('patient');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Login patient user
  Future<Map<String, dynamic>> loginPatient({
    required String identifier,
    required String password,
  }) async {
    try {
      // Check if identifier is an email (contains @)
      final isEmail = identifier.contains('@');

      final Map<String, dynamic> data = {
        'password': password,
      };

      if (isEmail) {
        data['email'] = identifier;
      } else {
        // Parse as mobile number - must be a valid integer
        final mobileNumber =
            int.tryParse(identifier.replaceAll(RegExp(r'[^\d]'), ''));
        if (mobileNumber == null) {
          throw Exception('Invalid mobile number format');
        }
        data['mobileNumber'] = mobileNumber;
      }

      final response = await _apiClient.post(
        ApiConstants.userLogin,
        data: data,
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('patient');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Register a new doctor
  Future<Map<String, dynamic>> registerDoctor({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String specialization,
    required String licenseNumber,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.authorizedRegister,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'password': password,
          'specialization': specialization,
          'licenseNumber': licenseNumber,
          'role': 'doctor',
        },
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('doctor');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Login doctor
  Future<Map<String, dynamic>> loginDoctor({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.authorizedLogin,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('doctor');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Register a new nurse
  Future<Map<String, dynamic>> registerNurse({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String licenseNumber,
    required List<String> specializations,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.nurseRegister,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'password': password,
          'licenseNumber': licenseNumber,
          'specializations': specializations,
          'role': 'nurse',
        },
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('nurse');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Login nurse
  Future<Map<String, dynamic>> loginNurse({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.nurseLogin,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.data['token'] != null) {
        await _apiClient.saveToken(response.data['token']);
        await _apiClient.saveUserRole('nurse');
      }

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    await _apiClient.clearTokens();
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    return await _apiClient.isAuthenticated();
  }

  /// Get current user role
  Future<String?> getUserRole() async {
    return await _apiClient.getUserRole();
  }

  /// Get current auth token
  Future<String?> getToken() async {
    return await _apiClient.getToken();
  }
}

/// Product Service
/// Handles product-related API calls
class ProductService {
  final ApiClient _apiClient = ApiClient();

  /// Get all products
  Future<List<Product>> getAllProducts() async {
    try {
      final response = await _apiClient.get(ApiConstants.products);
      return (response.data as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await _apiClient.get(
        ApiConstants.products,
        queryParameters: {'category': category},
      );
      return (response.data as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get product by ID
  Future<Product> getProductById(String id) async {
    try {
      final response = await _apiClient.get('${ApiConstants.products}/$id');
      return Product.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Search products
  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await _apiClient.get(
        '${ApiConstants.products}/search',
        queryParameters: {'q': query},
      );
      return (response.data as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }
}

/// Order Service
/// Handles order creation and tracking
class OrderService {
  final ApiClient _apiClient = ApiClient();

  /// Create a new order
  Future<Order> createOrder(Order order) async {
    try {
      final response = await _apiClient.post(
        '/orders',
        data: order.toJson(),
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get all orders for current user
  Future<List<Order>> getMyOrders() async {
    try {
      final response = await _apiClient.get('/orders/my-orders');
      return (response.data as List)
          .map((json) => Order.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get order by ID
  Future<Order> getOrderById(String orderId) async {
    try {
      final response = await _apiClient.get('/orders/$orderId');
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update order status
  Future<Order> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      final response = await _apiClient.patch(
        '/orders/$orderId/status',
        data: {'status': status.value},
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Cancel order
  Future<Order> cancelOrder(String orderId) async {
    try {
      final response = await _apiClient.patch(
        '/orders/$orderId/cancel',
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}

/// Appointment Service
/// Handles doctor appointment booking and management
class AppointmentService {
  final ApiClient _apiClient = ApiClient();

  /// Get all available doctors
  Future<List<dynamic>> getAllDoctors() async {
    try {
      final response = await _apiClient.get(ApiConstants.doctor);
      return response.data as List;
    } catch (e) {
      rethrow;
    }
  }

  /// Get doctor time slots
  Future<List<dynamic>> getDoctorTimeSlots(String doctorId) async {
    try {
      final response = await _apiClient.get(
        ApiConstants.doctorTimeslot,
        queryParameters: {'doctorId': doctorId},
      );
      return response.data as List;
    } catch (e) {
      rethrow;
    }
  }

  /// Book doctor appointment
  Future<Map<String, dynamic>> bookDoctorAppointment({
    required String doctorId,
    required String date,
    required String timeSlot,
    required String reason,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.doctorAppointment,
        data: {
          'doctorId': doctorId,
          'date': date,
          'timeSlot': timeSlot,
          'reason': reason,
        },
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Get my appointments
  Future<List<dynamic>> getMyAppointments() async {
    try {
      final response = await _apiClient.get(
        '${ApiConstants.doctorAppointment}/my-appointments',
      );
      return response.data as List;
    } catch (e) {
      rethrow;
    }
  }

  /// Cancel appointment
  Future<void> cancelAppointment(String appointmentId) async {
    try {
      await _apiClient.delete(
        '${ApiConstants.doctorAppointment}/$appointmentId',
      );
    } catch (e) {
      rethrow;
    }
  }
}

/// Lab Service
/// Handles lab test booking
class LabService {
  final ApiClient _apiClient = ApiClient();

  /// Get all lab centers
  Future<List<LabCenter>> getAllLabCenters() async {
    try {
      final response = await _apiClient.get(ApiConstants.labCenter);
      return (response.data as List)
          .map((json) => LabCenter.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get lab slots
  Future<List<dynamic>> getLabSlots(String labCenterId) async {
    try {
      final response = await _apiClient.get(
        ApiConstants.labSlot,
        queryParameters: {'labCenterId': labCenterId},
      );
      return response.data as List;
    } catch (e) {
      rethrow;
    }
  }

  /// Book lab test
  Future<Map<String, dynamic>> bookLabTest({
    required String labCenterId,
    required String testType,
    required String date,
    required String timeSlot,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.labTestBooking,
        data: {
          'labCenterId': labCenterId,
          'testType': testType,
          'date': date,
          'timeSlot': timeSlot,
        },
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Get my lab bookings
  Future<List<LabTestBooking>> getMyLabBookings() async {
    try {
      final response = await _apiClient.get(
        '${ApiConstants.labTestBooking}/my-bookings',
      );
      return (response.data as List)
          .map((json) => LabTestBooking.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }
}

/// Nurse Service
/// Handles nurse appointment booking
class NurseService {
  final ApiClient _apiClient = ApiClient();

  /// Get all nurses
  Future<List<Nurse>> getAllNurses() async {
    try {
      final response = await _apiClient.get(ApiConstants.allNurseMongo);
      return (response.data as List)
          .map((json) => Nurse.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get nurse time slots
  Future<List<dynamic>> getNurseTimeSlots(String nurseId) async {
    try {
      final response = await _apiClient.get(
        ApiConstants.nurseTimeslot,
        queryParameters: {'nurseId': nurseId},
      );
      return response.data as List;
    } catch (e) {
      rethrow;
    }
  }

  /// Book nurse appointment
  Future<Map<String, dynamic>> bookNurseAppointment({
    required String nurseId,
    required String serviceType,
    required String date,
    required String timeSlot,
    required String address,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.nurseAppointment,
        data: {
          'nurseId': nurseId,
          'serviceType': serviceType,
          'date': date,
          'timeSlot': timeSlot,
          'address': address,
        },
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  /// Get my nurse appointments
  Future<List<NurseAppointment>> getMyNurseAppointments() async {
    try {
      final response = await _apiClient.get(
        '${ApiConstants.nurseAppointment}/my-appointments',
      );
      return (response.data as List)
          .map((json) => NurseAppointment.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }
}

/// Health Record Service
/// Handles health record management
class HealthRecordService {
  final ApiClient _apiClient = ApiClient();

  /// Get all health records for current user
  Future<List<HealthRecord>> getMyHealthRecords() async {
    try {
      final response = await _apiClient.get('/health-records');
      return (response.data as List)
          .map((json) => HealthRecord.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get health records by type
  Future<List<HealthRecord>> getHealthRecordsByType(
      HealthRecordType type) async {
    try {
      final response = await _apiClient.get(
        '/health-records',
        queryParameters: {'type': type.value},
      );
      return (response.data as List)
          .map((json) => HealthRecord.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Upload health record
  Future<HealthRecord> uploadHealthRecord(HealthRecord record) async {
    try {
      final response = await _apiClient.post(
        '/health-records',
        data: record.toJson(),
      );
      return HealthRecord.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete health record
  Future<void> deleteHealthRecord(String recordId) async {
    try {
      await _apiClient.delete('/health-records/$recordId');
    } catch (e) {
      rethrow;
    }
  }
}

/// Notification Service
/// Handles notifications
class NotificationService {
  final ApiClient _apiClient = ApiClient();

  /// Get all notifications
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await _apiClient.get('/notifications');
      return (response.data as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get unread notifications
  Future<List<NotificationModel>> getUnreadNotifications() async {
    try {
      final response = await _apiClient.get(
        '/notifications',
        queryParameters: {'isRead': false},
      );
      return (response.data as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Mark notification as read
  Future<void> markAsRead(String notificationId) async {
    try {
      await _apiClient.patch(
        '/notifications/$notificationId/read',
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Mark all notifications as read
  Future<void> markAllAsRead() async {
    try {
      await _apiClient.patch('/notifications/read-all');
    } catch (e) {
      rethrow;
    }
  }

  /// Delete notification
  Future<void> deleteNotification(String notificationId) async {
    try {
      await _apiClient.delete('/notifications/$notificationId');
    } catch (e) {
      rethrow;
    }
  }
}
