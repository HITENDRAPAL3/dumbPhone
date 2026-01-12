import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/theme/smart_theme.dart';
import '../../core/theme/dumb_theme.dart';

part 'theme_provider.g.dart';

@riverpod
class ThemeController extends _$ThemeController {
  @override
  ThemeData build() {
    // Default to Smart Theme initially
    return SmartTheme.theme;
  }

  void setSmartMode() {
    state = SmartTheme.theme;
  }

  void setDumbMode() {
    state = DumbTheme.theme;
  }
}
