import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

class ThemeCubit extends Cubit<HomeeyThemeMode> {
  ThemeCubit(this._box) : super(_readInitial(_box));

  static const String boxName = 'homeey_prefs';
  static const String _themeKey = 'homeey-theme';

  final Box<dynamic> _box;

  static HomeeyThemeMode _readInitial(Box<dynamic> box) {
    final stored = box.get(_themeKey) as String?;
    return stored == 'dark' ? HomeeyThemeMode.dark : HomeeyThemeMode.light;
  }

  Future<void> setTheme(HomeeyThemeMode mode) async {
    final normalized = mode == HomeeyThemeMode.dark
        ? HomeeyThemeMode.dark
        : HomeeyThemeMode.light;
    await _box.put(_themeKey, normalized.name);
    emit(normalized);
  }

  Future<void> toggleDark(bool isDark) =>
      setTheme(isDark ? HomeeyThemeMode.dark : HomeeyThemeMode.light);
}
