import 'package:supabase_flutter/supabase_flutter.dart';

class MySupabaseService {
  static final MySupabaseService _instance = MySupabaseService._(
    supabaseClient: Supabase.instance.client,
  );
  static MySupabaseService get instance => _instance;

  MySupabaseService._({required SupabaseClient supabaseClient})
    : _supabase = supabaseClient;

  final SupabaseClient _supabase;
}
