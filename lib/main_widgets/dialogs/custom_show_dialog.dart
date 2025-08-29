import 'package:flutter/material.dart';
import 'package:solva/navigation/custom_navigation.dart';

Future<void> showCustomDialog({bool? dismiss, required Widget dialog}) {
  return showDialog(
    barrierDismissible: dismiss ?? false,
    context: CustomNavigator.navigatorState.currentContext!,
    builder: (_) => dialog,
  );
}