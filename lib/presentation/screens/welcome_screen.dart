import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/screen_body.dart';
import '../../app/spacing.dart';
import '../../app/router.dart';
import '../widgets/common_widgets.dart';
import '../widgets/primary_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: ScreenBody(
      centered: true,
      maxWidth: 420,
      padding: const EdgeInsets.all(Gap.l),
      children: [
        const Center(child: BrandMark(size: 80)),
        const SizedBox(height: Gap.l),
        Text(
          'Campus Bites',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: Gap.s),
        const Text(
          'Order ahead from your campus cafés.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Gap.l),
        PrimaryButton(
          label: 'Get started',
          onPressed: () => context.pushNamed(AppRoute.login.name),
        ),
      ],
    ),
  );
}
