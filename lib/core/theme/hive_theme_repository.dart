import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/core/constants/app_constants.dart';
import 'package:tasks_app/core/error/failures.dart';

import 'theme_repository.dart';

class HiveThemeRepository implements ThemeRepository {
  HiveThemeRepository(this._box);

  final Box<dynamic> _box;

  @override
  Either<Failure, ThemeMode?> readThemeMode() {
    try {
      return switch (_box.get(AppConstants.themeKey)) {
        null => const Right(null),
        'system' => const Right(ThemeMode.system),
        'light' => const Right(ThemeMode.light),
        'dark' => const Right(ThemeMode.dark),
        _ => const Left(StorageFailure('Could not read theme preference')),
      };
    } catch (_) {
      return const Left(StorageFailure('Could not read theme preference'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveThemeMode(ThemeMode mode) async {
    try {
      await _box.put(AppConstants.themeKey, mode.name);
      return const Right(unit);
    } catch (_) {
      return const Left(StorageFailure('Could not save theme preference'));
    }
  }
}
