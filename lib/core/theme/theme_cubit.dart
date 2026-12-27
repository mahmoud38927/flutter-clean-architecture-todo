import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/core/error/failures.dart';

import 'theme_repository.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._repository) : super(ThemeMode.system);

  final ThemeRepository _repository;

  void loadTheme() {
    final result = _repository.readThemeMode();
    result.fold(_reportFailure, (mode) {
      if (mode != null) emit(mode);
    });
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final result = await _repository.saveThemeMode(mode);
    result.fold(_reportFailure, (_) => emit(mode));
  }

  /// system -> light -> dark -> system
  Future<void> cycle() {
    return setThemeMode(switch (state) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    });
  }

  void _reportFailure(Failure failure) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: failure, stack: StackTrace.current),
    );
  }
}
