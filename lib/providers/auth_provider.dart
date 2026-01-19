import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  AuthProvider() {
    _initAuth();
  }

  void _initAuth() {
    _authService.authStateChanges.listen((User? user) async {
      if (user != null) {
        _currentUser = await _authService.getUserData(user.uid);
      } else {
        _currentUser = null;
      }
      notifyListeners();
    });
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
    String? school,
    String? major,
    String? grade,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      _currentUser = await _authService.signUp(
        email: email,
        password: password,
        name: name,
        role: role,
        phone: phone,
        school: school,
        major: major,
        grade: grade,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    try {
      print('[AuthProvider] Sign in started for: $email');
      _isLoading = true;
      notifyListeners();

      _currentUser = await _authService.signIn(
        email: email,
        password: password,
      );

      print('[AuthProvider] Sign in result - currentUser: $_currentUser');
      print('[AuthProvider] currentUser role: ${_currentUser?.role}');

      if (_currentUser == null) {
        throw Exception('Sign in failed: User data not found');
      }

      _isLoading = false;
      notifyListeners();
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _authService.signOut();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? school,
    String? major,
    String? grade,
    String? address,
    String? photoUrl,
  }) async {
    try {
      if (_currentUser != null) {
        await _authService.updateUserProfile(
          uid: _currentUser!.id,
          name: name,
          phone: phone,
          school: school,
          major: major,
          grade: grade,
          address: address,
          photoUrl: photoUrl,
        );

        // Refresh user data
        _currentUser = await _authService.getUserData(_currentUser!.id);
        notifyListeners();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _authService.resetPassword(email);
    } catch (e) {
      rethrow;
    }
  }
}
