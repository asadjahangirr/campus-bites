import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../app/spacing.dart';
import '../../data/cafe_catalog.dart';
import '../../data/sample_data.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class CafeFormScreen extends ConsumerStatefulWidget {
  const CafeFormScreen({super.key, this.cafe});
  final Cafe? cafe;

  @override
  ConsumerState<CafeFormScreen> createState() => _CafeFormScreenState();
}

class _CafeFormScreenState extends ConsumerState<CafeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.cafe?.name);
  late final _location = TextEditingController(text: widget.cafe?.location);

  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final catalog = ref.read(cafeCatalogProvider.notifier);
    final id = widget.cafe?.id;
    if (id == null) {
      catalog.add(name: _name.text, location: _location.text);
    } else {
      catalog.update(id, name: _name.text, location: _location.text);
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved')));
    if (context.canPop()) {
      context.pop();
    } else if (id case final String cafeId) {
      context.goNamed(AppRoute.menu.name, pathParameters: {'cafeId': cafeId});
    } else {
      context.goNamed(AppRoute.home.name);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.cafe == null ? 'Add café' : 'Edit café')),
    body: Form(
      key: _formKey,
      child: ScreenBody(
        children: [
          TextFormField(
            controller: _name,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            maxLength: 48,
            decoration: const InputDecoration(labelText: 'Café name'),
            validator: (value) =>
                (value ?? '').trim().isEmpty ? 'Enter a café name' : null,
          ),
          const SizedBox(height: Gap.m),
          TextFormField(
            controller: _location,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.sentences,
            maxLength: 100,
            decoration: const InputDecoration(labelText: 'Campus location'),
            validator: (value) =>
                (value ?? '').trim().isEmpty ? 'Enter a campus location' : null,
            onFieldSubmitted: (_) => _save(),
          ),
          const SizedBox(height: Gap.l),
          PrimaryButton(label: 'Save', onPressed: _save),
        ],
      ),
    ),
  );
}
