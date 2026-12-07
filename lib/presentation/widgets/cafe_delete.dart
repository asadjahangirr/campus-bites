import 'package:material_ui/material_ui.dart';

import '../../data/cafe_catalog.dart';
import '../../data/sample_data.dart';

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

void deleteCafe(
  ScaffoldMessengerState messenger,
  CafeCatalog catalog,
  Cafe cafe,
) {
  final deleted = catalog.remove(cafe.id);
  if (deleted == null) return;
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Text('${cafe.name} deleted'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => catalog.restore(deleted),
      ),
    ),
  );
}
