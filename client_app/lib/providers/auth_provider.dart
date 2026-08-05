import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  final ApiService _api = ApiService();

  String? token;
  Map<String, dynamic>? currentUser;
  bool isLoading = false;

  bool get isLoggedIn => token != null;

  Future<void> loadSession() async {
    token = await _storage.read(key: 'auth_token');
    notifyListeners();
  }

  Future<bool> requestOtp(String phone) async {
    isLoading = true;
    notifyListeners();
    final res = await _api.post('/auth/client/request-otp', {'phone': phone});
    isLoading = false;
    notifyListeners();
    return res['success'] == true;
  }

  Future<bool> verifyOtp(String phone, String code) async {
    isLoading = true;
    notifyListeners();
    final res = await _api.post('/auth/client/verify-otp', {
      'phone': phone,
      'otp': code,
    });
    isLoading = false;
    if (res['success'] == true) {
      token = res['token'];
      currentUser = res['user'];
      await _storage.write(key: 'auth_token', value: token);
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    token = null;
    currentUser = null;
    await _storage.delete(key: 'auth_token');
    notifyListeners();
  }
}
