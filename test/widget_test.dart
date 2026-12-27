import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/core/constants/app_constants.dart';
import 'package:tasks_app/core/theme/hive_theme_repository.dart';
import 'package:tasks_app/core/theme/theme_cubit.dart';

void main() {
  late Directory directory;
  late Box<dynamic> box;
  late HiveThemeRepository repository;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('tickd_theme_test_');
    Hive.init(directory.path);
    box = await Hive.openBox<dynamic>(AppConstants.tasksBox);
    repository = HiveThemeRepository(box);
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('reads and saves the selected theme mode', () async {
    expect(
      repository.readThemeMode().fold(
        (failure) => fail(failure.message),
        (mode) => mode,
      ),
      isNull,
    );

    final result = await repository.saveThemeMode(ThemeMode.dark);
    result.fold(
      (failure) => fail(failure.message),
      (_) => expect(
        repository.readThemeMode().fold(
          (failure) => fail(failure.message),
          (mode) => mode,
        ),
        ThemeMode.dark,
      ),
    );
  });

  test('loads the saved mode and cycles system, light, dark, system', () async {
    final saveResult = await repository.saveThemeMode(ThemeMode.dark);
    saveResult.fold(
      (failure) => fail(failure.message),
      (_) {},
    );

    final cubit = ThemeCubit(repository)..loadTheme();
    expect(cubit.state, ThemeMode.dark);

    await cubit.setThemeMode(ThemeMode.system);
    expect(cubit.state, ThemeMode.system);

    await cubit.cycle();
    expect(cubit.state, ThemeMode.light);
    await cubit.cycle();
    expect(cubit.state, ThemeMode.dark);
    await cubit.cycle();
    expect(cubit.state, ThemeMode.system);

    expect(
      repository.readThemeMode().fold(
        (failure) => fail(failure.message),
        (mode) => mode,
      ),
      ThemeMode.system,
    );
    await cubit.close();
  });

  test('rejects an unrecognised stored theme mode', () async {
    await box.put(AppConstants.themeKey, 'sepia');

    final result = repository.readThemeMode();

    expect(result.fold((_) => true, (_) => false), isTrue);
  });
}
