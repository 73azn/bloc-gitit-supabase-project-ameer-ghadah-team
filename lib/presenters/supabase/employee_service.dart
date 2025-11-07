import 'package:supabase_flutter/supabase_flutter.dart';

class EmployeeService {
  final client = Supabase.instance.client;
  final String table = 'profiles';

  Future<List<Map<String, dynamic>>> fetchEmployees() async {
    final response = await client
        .from(table)
        .select('*')
        .eq('role', 'employee'); 
    return List<Map<String, dynamic>>.from(response);
  }
}
