import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;
  Future<bool> login({required String email, required String password}) async {
    try {
      final AuthResponse res = await Supabase.instance.client.auth
          .signInWithPassword(email: email, password: password);
      final Session? session = res.session;
      final User? user = res.user;

      if (user == null || session == null) {
        throw (FormatException("Login failed"));
      }
      GetIt.I.registerSingleton<Session>(session);
      GetIt.I.registerSingleton<User>(user);
      return true;
    } catch (e) {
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

      return true;
    } catch (e) {
      return false;
    }
  }
}
