import 'package:flutter/material.dart';

class MockUser {
  final String uid;
  final String email;
  final String? displayName;

  MockUser({required this.uid, required this.email, this.displayName});
}

class AuthProvider extends ChangeNotifier {
  MockUser? _user;
  String? _role;

  MockUser? get user => _user;
  String? get role => _role;
  String? get userEmail => _user?.email;
  bool get isAuthenticated => _user != null;
  bool get isStudent => _role == 'student';
  bool get isTeacher => _role == 'teacher';
  bool get isAdmin => _role == 'admin';

  AuthProvider();

  void _determineRole(String? email) {
    if (email == null) return;
    if (email.contains('@teacher') || email.contains('@faculty')) {
      _role = 'teacher';
    } else if (email.contains('@admin')) {
      _role = 'admin';
    } else {
      _role = 'student';
    }
  }

  Future<void> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }
    _user = MockUser(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      displayName: email.split('@')[0],
    );
    _determineRole(email);
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }
    _user = MockUser(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      displayName: email.split('@')[0],
    );
    _determineRole(email);
    notifyListeners();
  }

  Future<void> signOut() async {
    _user = null;
    _role = null;
    notifyListeners();
  }

  /// Sign in as admin with verified credentials
  Future<void> signInAsAdmin(String email, String displayName) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _user = MockUser(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      displayName: displayName,
    );
    _role = 'admin';
    notifyListeners();
  }
}
