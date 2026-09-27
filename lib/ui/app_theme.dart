import 'package:flutter/material.dart';

/// Тема production-приложения и тестов (единый seed).
ThemeData get commissariatTheme =>
    ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green.shade800), useMaterial3: true);
