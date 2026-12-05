import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  // При запуске выбирается светлая тема.
  ThemeCubit() : super(ThemeMode.light);

  void toggleTheme() {
    // emit сообщает подписчикам, какой набор цветов применить.
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}
