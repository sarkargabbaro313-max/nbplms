// /// Service for managing admin authentication
// class AdminAuthService {
//   // Default admin credentials - In production, these should be in backend
//   static const String defaultAdminEmail = 'admin@nbps.edu';
//   static const String defaultAdminPassword = 'Admin@123456';

//   // Additional admin credentials
//   static const List<Map<String, String>> adminCredentials = [
//     {'email': 'admin@nbps.edu', 'password': 'Admin@123456', 'name': 'Admin'},
//     {
//       'email': 'principal@nbps.edu',
//       'password': 'Principal@123456',
//       'name': 'Principal',
//     },
//   ];

//   /// Verify if the provided credentials are valid admin credentials
//   static Future<bool> verifyAdminCredentials(
//     String email,
//     String password,
//   ) async {
//     await Future.delayed(const Duration(milliseconds: 500));

//     for (final credentials in adminCredentials) {
//       if (credentials['email'] == email &&
//           credentials['password'] == password) {
//         return true;
//       }
//     }
//     return false;
//   }

//   /// Get admin name from email
//   static String getAdminName(String email) {
//     for (final credentials in adminCredentials) {
//       if (credentials['email'] == email) {
//         return credentials['name'] ?? email.split('@')[0];
//       }
//     }
//     return email.split('@')[0];
//   }

//   /// Check if an email is registered as admin
//   static bool isAdminEmail(String email) {
//     return adminCredentials.any((cred) => cred['email'] == email);
//   }
// }
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ADMIN AUTH SERVICE
class AdminAuthService {
  // Private constructor
  AdminAuthService._();

  // Key prefix for storing admin passwords in SharedPreferences
  static const String _adminPasswordPrefix = 'admin_password_';
  static const String _adminPasswordSetPrefix = 'admin_password_set_';

  /// Admin credentials list - allows registration
  static const List<Map<String, String>> adminCredentials = [
    {'email': 'admin@nbps.edu', 'name': 'Admin'},
    {'email': 'principal@nbps.edu', 'name': 'Principal'},
  ];

  /// Check if admin has set a custom password
  static Future<bool> hasCustomPassword(String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final normalizedEmail = email.trim().toLowerCase();
      return prefs.getBool('$_adminPasswordSetPrefix$normalizedEmail') ?? false;
    } catch (e) {
      debugPrint("Error checking password: $e");
      return false;
    }
  }

  /// Set custom password for admin
  static Future<bool> setCustomPassword(String email, String password) async {
    try {
      if (password.trim().isEmpty) {
        throw Exception('Password cannot be empty');
      }
      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      final prefs = await SharedPreferences.getInstance();
      final normalizedEmail = email.trim().toLowerCase();

      // Store password and mark as set
      await prefs.setString(
        '$_adminPasswordPrefix$normalizedEmail',
        password.trim(),
      );
      await prefs.setBool('$_adminPasswordSetPrefix$normalizedEmail', true);

      return true;
    } catch (e) {
      debugPrint("Error setting password: $e");
      rethrow;
    }
  }

  /// Verify admin credentials with custom password
  static Future<bool> verifyAdminCredentials(
    String email,
    String password,
  ) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final normalizedEmail = email.trim().toLowerCase();
      final normalizedPassword = password.trim();

      // Check if email is registered as admin
      final isAdminEmail = adminCredentials.any(
        (cred) => cred['email']!.trim().toLowerCase() == normalizedEmail,
      );

      if (!isAdminEmail) {
        return false;
      }

      // Check if admin has set a custom password
      final hasCustom = await hasCustomPassword(email);

      if (hasCustom) {
        // Verify custom password
        final prefs = await SharedPreferences.getInstance();
        final storedPassword = prefs.getString(
          '$_adminPasswordPrefix$normalizedEmail',
        );
        return storedPassword == normalizedPassword;
      }

      // Fallback to default credentials if no custom password set
      final defaultAdmin = adminCredentials.firstWhere(
        (cred) => cred['email']!.trim().toLowerCase() == normalizedEmail,
        orElse: () => {},
      );

      return defaultAdmin.isNotEmpty;
    } catch (e) {
      debugPrint("Admin Login Error: $e");
      return false;
    }
  }

  /// Get admin name from email
  static String getAdminName(String email) {
    try {
      final normalizedEmail = email.trim().toLowerCase();
      final admin = adminCredentials.firstWhere(
        (cred) => cred['email']!.trim().toLowerCase() == normalizedEmail,
        orElse: () => {},
      );

      return admin.isNotEmpty ? (admin['name'] ?? 'Admin') : 'Admin';
    } catch (e) {
      return 'Admin';
    }
  }

  /// Check if email is admin
  static bool isAdminEmail(String email) {
    return adminCredentials.any(
      (cred) =>
          cred['email']!.trim().toLowerCase() == email.trim().toLowerCase(),
    );
  }

  /// Get all admin emails
  static List<String> getAllAdminEmails() {
    return adminCredentials.map((cred) => cred['email']!).toList();
  }
}
