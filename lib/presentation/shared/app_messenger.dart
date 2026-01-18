import 'dart:async';
import 'package:flutter/material.dart';

final rootMessengerKey = GlobalKey<ScaffoldMessengerState>();

ScaffoldMessengerState? get messenger => rootMessengerKey.currentState;

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showAutoSnackBar(
  SnackBar snackBar, {
  Duration forceCloseAfter = const Duration(seconds: 4),
}) {
  final m = messenger;
  if (m == null) {
    // App ainda não montou o ScaffoldMessenger (primeiro frame)
    return null;
  }

  m.removeCurrentSnackBar();
  final controller = m.showSnackBar(snackBar);

  Timer(forceCloseAfter + const Duration(milliseconds: 250), () {
    controller.close();
  });

  return controller;
}
