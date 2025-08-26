import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:themes_in_flutter/cache/cache_helper_key.dart';
import 'package:themes_in_flutter/cache/cahce_helper.dart';

part 'app_state.dart';

enum ThemeModeState { light, dark, system }

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitial()) {
    _loadTheme();
  }

  //select theme
  static AppCubit get(context) => BlocProvider.of(context);
  ThemeModeState currentTheme = ThemeModeState.system;

  Future<void> selectTheme(ThemeModeState themeMode) async {
    currentTheme = themeMode;
    await CacheHelper().saveData(
      key: CacheHelperKey.themeMode,
      value: currentTheme.name,
    );
    emit(ThemeChangedState());
  }

  //get theme
  ThemeMode getTheme() {
    switch (currentTheme) {
      case ThemeModeState.light:
        return ThemeMode.light;
      case ThemeModeState.dark:
        return ThemeMode.dark;
      case ThemeModeState.system:
        return ThemeMode.system;
    }
  }

  // load theme
  Future<void> _loadTheme() async {
    String? savedTheme = await CacheHelper().getData(
      key: CacheHelperKey.themeMode,
    );

    if (savedTheme != null) {
      currentTheme = ThemeModeState.values.firstWhere(
        (element) => element.name == savedTheme,
        orElse: () => ThemeModeState.system,
      );
    }
    emit(ThemeChangedState());
  }
}
