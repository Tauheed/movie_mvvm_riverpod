import 'package:flutter_riverpod/legacy.dart';
import '../../../enums/theme_enum.dart';
import 'package:shared_preferences/shared_preferences.dart';

final themeProvider = StateNotifierProvider<ThemeProvider, ThemeEnum>((_) => ThemeProvider());

class ThemeProvider extends StateNotifier<ThemeEnum>{
  ThemeProvider(): super(ThemeEnum.light) {
    _loadInitialTheme();
  }

  final themeKey = 'isLightTheme';

  void _loadInitialTheme() async {

    final sharedObj = await SharedPreferences.getInstance();
    bool isLightTheme = sharedObj.getBool(themeKey) ?? false;
    state = isLightTheme ? ThemeEnum.light:ThemeEnum.dark;
  }

  Future toggleTheme() async {
    final sharedObj = await SharedPreferences.getInstance();
    if (state == ThemeEnum.light) {
      state = ThemeEnum.dark;
      await sharedObj.setBool(themeKey, false);
    } else {
      state = ThemeEnum.light;
      await sharedObj.setBool(themeKey, true);
    }
  }
}