import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://bwyaecwvimotsvtdikfr.supabase.co', // From Supabase Dashboard
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ3eWFlY3d2aW1vdHN2dGRpa2ZyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg2OTc3NTYsImV4cCI6MjA3NDI3Mzc1Nn0.ChQCorgLJPDuAJmP8Yojq-TNfYA0Goz9tG3B-3YEKGE', // From Supabase Dashboard
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}