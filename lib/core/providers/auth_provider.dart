import 'package:flutter/material.dart';
import '../../data/services/api_services.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _userRole;

  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get userRole => _userRole;

  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();
    try {
      _isAuthenticated = await _authService.isAuthenticated();
      if (_isAuthenticated) {
        _userRole = await _authService.getUserRole();
      }
    } catch (e) {
      _isAuthenticated = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(
      {required String identifier,
      required String password,
      required String role}) async {
    _isLoading = true;
    notifyListeners();
    try {
      if (role == 'Patient') {
        await _authService.loginPatient(
            identifier: identifier, password: password);
      } else if (role == 'Doctor') {
        await _authService.loginDoctor(email: identifier, password: password);
      } else if (role == 'Nurse') {
        await _authService.loginNurse(email: identifier, password: password);
      }
      await checkAuthStatus();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> register({
    required String role,
    required Map<String, dynamic> data,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      if (role == 'Patient') {
        await _authService.registerPatient(
          firstName: data['firstName'],
          lastName: data['lastName'],
          email: data['email'],
          mobileNumber: data['mobileNumber'],
          password: data['password'],
          age: int.parse(data['age'].toString()),
          gender: data['gender'],
        );
      } else if (role == 'Doctor') {
        await _authService.registerDoctor(
          firstName: data['firstName'],
          lastName: data['lastName'],
          email: data['email'],
          password: data['password'],
          specialization: data['specialization'],
          licenseNumber: data['licenseNumber'],
        );
      } else if (role == 'Nurse') {
        await _authService.registerNurse(
          firstName: data['firstName'],
          lastName: data['lastName'],
          email: data['email'],
          password: data['password'],
          licenseNumber: data['licenseNumber'],
          specializations: (data['specializations'] as List)
              .map((e) => e.toString())
              .toList(),
        );
      }
      await checkAuthStatus();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _isAuthenticated = false;
    _userRole = null;
    notifyListeners();
  }
}
