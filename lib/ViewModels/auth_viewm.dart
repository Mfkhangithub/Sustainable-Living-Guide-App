/* ===================================================================
   FILE: lib/viewmodels/auth_viewmodel.dart
=================================================================== */

import 'package:eproject/Models/usermodel.dart';
import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(Duration(seconds: 1)); // simulate
    _user = User(id: 'u1', name: 'Demo User', email: email);
    _isLoading = false;
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
