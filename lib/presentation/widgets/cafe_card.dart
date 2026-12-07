import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import 'app_card.dart';
import 'common_widgets.dart';

class CafeCard extends StatelessWidget {
  const CafeCard(
    this.cafe, {
    super.key,
    this.featured = false,
    this.query = '',
  });

  final Cafe cafe;
  final bool featured;
  final String query;

  @override
  Widget build(BuildContext context) => AppCard(
    title: cafe.name,
    subtitle: cafe.location,
    leading: CircleAvatar(
      backgroundColor: featured ? clay : oat,
      foregroundColor: rust,
      child: Text(cafe.id),
    ),
    trailing: Tag(
      cafe.open ? 'Open' : 'Closed',
      background: cafe.open ? sage : oat,
    ),
    onTap: () => context.pushNamed(
      AppRoute.menu.name,
      pathParameters: {'cafeId': cafe.id},
      queryParameters: {if (query.isNotEmpty) 'q': query},
    ),
  );
}
