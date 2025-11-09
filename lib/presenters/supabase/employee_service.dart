import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_management/core/models/profile/profile_model.dart';

class EmployeeService {
  final _supabase = Supabase.instance.client;
  final String table = 'profiles';

  Future<List<ProfileModel>> fetchEmployees() async {
    try {
      final response = await _supabase
          .from(table)
          .select()
          .eq('role', 'employee');
      return (response as List)
          .map((json) => ProfileModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch employees: $e');
    }
  }

  Future<void> addEmployee({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final authResponse = await _supabase.auth.admin.createUser(
        AdminUserAttributes(email: email, password: password),
      );

      final userId = authResponse.user?.id;
      if (userId == null) {
        throw Exception("Failed to create employee user.");
      }

      final profile = {'id': userId, 'full_name': fullName ?? ''};

      await _supabase.from(table).insert(profile);
    } catch (e) {
      throw Exception('Failed to add employee: $e');
    }
  }

  Future<void> deleteEmployee(String id) async {
    try {
      await _supabase.from(table).delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete employee: $e');
    }
  }
}
