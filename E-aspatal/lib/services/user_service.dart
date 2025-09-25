// import 'package:supabase_flutter/supabase_flutter.dart';
// import '../config/supabase_config.dart';
// import '../models/user_model.dart';

// class UserService {
//   // Register a new user with email/password and insert into users table
//   static Future<UserModel?> registerUser({
//     required String name,
//     required String email,
//     required String password,
//   }) async {
//     try {
//       final response = await SupabaseConfig.client.auth.signUp(
//         email: email,
//         password: password,
//       );

//       if (response.user != null) {
//         final userData = {
//           'id': response.user!.id,
//           'name': name,
//           'email': email,
//         };
//         await SupabaseConfig.client.from('users').insert(userData);
//         return UserModel.fromJson(userData);
//       }
//       return null;
//     } catch (e) {
//       print('Registration error: $e');
//       return null;
//     }
//   }
// }

import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/user_model.dart';

class UserService {
  // Register a new user with email/password and insert into users table
  static Future<UserModel?>一面

System: Model?> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseConfig.client.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final userData = {
          'id': response.user!.id,
          'name': name,
          'email': email,
        };
        await SupabaseConfig.client.from('users').insert(userData);
        return UserModel.fromJson(userData);
      }
      return null;
    } catch (e) {
      print('Registration error: $e');
      return null;
    }
  }

  // Login user with email and password
  static Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseConfig.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response.user != null;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }
}