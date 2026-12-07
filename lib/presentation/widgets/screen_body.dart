import 'package:material_ui/material_ui.dart';

import '../../app/spacing.dart';

class ScreenBody extends StatelessWidget {
  const ScreenBody({
    super.key,
    required this.children,
    this.maxWidth = 600,
    this.padding = const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, Gap.l),
    this.centered = false,
  });

  final List<Widget> children;
  final double maxWidth;
  final EdgeInsets padding;
  final bool centered;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Align(
      alignment: centered ? Alignment.center : Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: ListView(
          padding: padding,
          shrinkWrap: centered,
          children: children,
        ),
      ),
    ),
  );
}
