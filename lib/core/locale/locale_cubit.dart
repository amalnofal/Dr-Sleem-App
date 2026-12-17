import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(super.initialState);

  static const _key = 'locale';

  static Future<LocaleCubit> load() async {
    final prefs = await SharedPreferences.getInstance();
    return LocaleCubit(Locale(prefs.getString(_key) ?? 'en'));
  }

  Future<void> setLocale(Locale locale) async {
    emit(locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, locale.languageCode);
  }
}
