import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/core/error/failures.dart';

abstract interface class ThemeRepository {
  Either<Failure, ThemeMode?> readThemeMode();

  Future<Either<Failure, Unit>> saveThemeMode(ThemeMode mode);
}
