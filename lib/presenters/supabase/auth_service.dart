import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/common/main_user_utils.dart';
import 'package:task_management/core/models/profile/profile_model.dart';

class AuthService {
  final supabase = Supabase.instance.client;
  Future<bool> login({required String email, required String password}) async {
    try {
      final AuthResponse res = await Supabase.instance.client.auth
          .signInWithPassword(email: email, password: password);

      final User? user = res.user;
      if (user == null) {
        throw Exception('Sign up failed');
      }

      await MainUserUtils.init(user);
      return true;
    } catch (e) {
      printToConsole(e.toString());
      return false;
    }
  }

  Future<bool> signup({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final AuthResponse res = await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
      );

      final user = res.user;
      if (user == null) throw Exception('Sign up failed');

      await supabase.from('profiles').insert({
        'id': user.id,
        'full_name': fullName,
      });
      await MainUserUtils.init(user);
      return true;
    } catch (e) {
      printToConsole(e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
  }
}
