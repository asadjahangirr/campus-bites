import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../data/cafe_catalog.dart';
import '../../data/sample_data.dart';
import 'app_card.dart';

class CafeCard extends ConsumerWidget {
  const CafeCard(this.cafe, {super.key, this.query = ''});

  final Cafe cafe;
  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      title: cafe.name,
      subtitle: '${cafe.location}\n${cafe.open ? 'Open' : 'Closed'}',
      leading: CircleAvatar(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        child: Text(cafe.initials),
      ),
      trailing: IconButton(
        tooltip: cafe.favorite
            ? 'Remove ${cafe.name} from favorites'
            : 'Favorite ${cafe.name}',
        isSelected: cafe.favorite,
        icon: const Icon(Icons.favorite_border),
        selectedIcon: Icon(Icons.favorite, color: colors.primary),
        onPressed: () =>
            ref.read(cafeCatalogProvider.notifier).toggleFavorite(cafe.id),
      ),
      onTap: () => context.pushNamed(
        AppRoute.menu.name,
        pathParameters: {'cafeId': cafe.id},
        queryParameters: {if (query.isNotEmpty) 'q': query},
      ),
    );
  }
}
