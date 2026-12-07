import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/spacing.dart';
import '../../data/cafe_catalog.dart';
import 'cafe_feedback.dart';
import 'common_widgets.dart';

class CafeCatalogLoading extends StatelessWidget {
  const CafeCatalogLoading({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(Gap.l),
    child: Center(
      child: CircularProgressIndicator(semanticsLabel: 'Loading cafés'),
    ),
  );
}

class CafeCatalogError extends ConsumerWidget {
  const CafeCatalogError(this.error, {super.key});
  final Object error;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Could not load cafés',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: Gap.s),
        Text(cafeErrorMessage(error)),
        const SizedBox(height: Gap.s),
        OutlinedButton(
          onPressed: () {
            if (ref.read(cafeRepositoryProvider).hasError) {
              ref.invalidate(cafeRepositoryProvider);
            }
            ref.invalidate(cafeCatalogProvider);
          },
          child: const Text('Retry'),
        ),
      ],
    ),
  );
}
