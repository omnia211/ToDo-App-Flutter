import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final _auth = AuthService();
  bool isLoading = false;

  Future<bool> login(String email, String pass) async {
    try {
      isLoading = true;
      notifyListeners();
      await _auth.login(email, pass);
      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String email, String pass) async {
    try {
      isLoading = true;
      notifyListeners();
      await _auth.register(email, pass);
      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  get user => _auth.currentUser;

  logout() => _auth.logout();
}
