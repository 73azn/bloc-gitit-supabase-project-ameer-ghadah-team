import 'package:supabase_flutter/supabase_flutter.dart';


class SupabaseIntegration {
  late SupabaseClient _supabase;

  SupabaseIntegration({required SupabaseClient supabase}) {
    _supabase = supabase;
  }
}