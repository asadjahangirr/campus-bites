import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';

class UnavailableScreen extends StatelessWidget {
  const UnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Page unavailable')),
    body: EmptyMessage(
      icon: Icons.search_off_outlined,
      title: 'Page unavailable',
      message: 'This café, item, or order is unavailable in the demo.',
      actions: [
        PrimaryButton(
          label: 'Back to home',
          onPressed: () => goToTab(context, 0),
        ),
      ],
    ),
  );
}
