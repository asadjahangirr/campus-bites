import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../data/cafe_repository.dart';

String cafeErrorMessage(Object error) => switch (error) {
  CafeDataException(:final message) => message,
  _ => 'Check your connection and try again.',
};

void showCafeMessage(
  ScaffoldMessengerState messenger,
  String message, {
  SnackBarAction? action,
}) {
  if (!messenger.mounted) return;
  messenger.clearSnackBars();
  messenger.showSnackBar(SnackBar(content: Text(message), action: action));
}

void showCafeWriteResult(
  ScaffoldMessengerState messenger,
  CafeWrite result, {
  required String saved,
  required String failed,
  SnackBarAction? action,
}) {
  final pending = result.pending;
  showCafeMessage(
    messenger,
    pending == null ? saved : 'Waiting to sync with Firebase',
    action: action,
  );
  if (pending != null) {
    unawaited(
      pending.then<void>(
        (_) {},
        onError: (Object error) {
          showCafeMessage(messenger, '$failed. ${cafeErrorMessage(error)}');
        },
      ),
    );
  }
}
