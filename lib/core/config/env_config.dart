import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  const EnvConfig._();

  static String _cleanUrl(String raw) {
    var cleaned = raw.trim();
    cleaned = cleaned.replaceAll(RegExp(r'/rest/v1/?$'), '');
    cleaned = cleaned.replaceAll(RegExp(r'/+$'), '');
    return cleaned;
  }

  static String get supabaseUrl {
    const fromDefine = String.fromEnvironment('SUPABASE_URL');
    if (fromDefine.isNotEmpty) return _cleanUrl(fromDefine);
    return _cleanUrl(dotenv.maybeGet('SUPABASE_URL') ?? '');
  }

  static String get supabaseAnonKey {
    const fromDefine = String.fromEnvironment('SUPABASE_ANON_KEY');
    if (fromDefine.isNotEmpty) return fromDefine;
    return dotenv.maybeGet('SUPABASE_ANON_KEY') ?? '';
  }

  static String get webApiBaseUrl {
    const fromDefine = String.fromEnvironment('WEB_API_BASE_URL');
    if (fromDefine.isNotEmpty) return fromDefine;
    return dotenv.maybeGet('WEB_API_BASE_URL') ??
        'https://homeey-website.vercel.app';
  }

  static bool get isSupabaseConfigured =>
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty &&
      !supabaseUrl.contains('YOUR_PROJECT_REF') &&
      !supabaseAnonKey.contains('YOUR_SUPABASE_ANON_KEY');
}
