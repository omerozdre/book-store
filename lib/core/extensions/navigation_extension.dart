import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  Future<T?> pushPage<T>(Widget page) {
    return Navigator.of(
      this,
    ).push<T>(MaterialPageRoute<T>(builder: (_) => page));
  }
}
