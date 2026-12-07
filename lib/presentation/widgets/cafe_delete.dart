import 'package:material_ui/material_ui.dart';

import '../../data/cafe.dart';
import '../../data/cafe_repository.dart';
import 'cafe_feedback.dart';

Future<bool> confirmCafeDeletion(BuildContext context, Cafe cafe) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete this café?'),
        content: Text('Remove ${cafe.name} from the café list?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    ) ??
    false;

Future<void> deleteCafe(
  ScaffoldMessengerState messenger,
  Future<CafeRepository> repository,
  Cafe cafe,
) async {
  try {
    final repo = await repository;
    final result = await repo.remove(cafe.id);
    showCafeWriteResult(
      messenger,
      result,
      saved: '${cafe.name} deleted',
      failed: 'Could not delete the café',
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () async {
          try {
            final restored = await repo.restore(cafe);
            showCafeWriteResult(
              messenger,
              restored,
              saved: '${cafe.name} restored',
              failed: 'Could not restore the café',
            );
          } catch (error) {
            showCafeMessage(
              messenger,
              'Could not restore the café. ${cafeErrorMessage(error)}',
            );
          }
        },
      ),
    );
  } catch (error) {
    showCafeMessage(
      messenger,
      'Could not delete the café. ${cafeErrorMessage(error)}',
    );
  }
}
