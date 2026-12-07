import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../widgets/cafe_card.dart';
import '../widgets/common_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  bool _openOnly = false;

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final results = cafes.where(
      (cafe) =>
          (!_openOnly || cafe.open) &&
          (cafe.name.toLowerCase().contains(query) ||
              (menus[cafe.id] ?? const []).any(
                (food) => food.name.toLowerCase().contains(query),
              )),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search & filter'),
        actions: const [CartButton()],
      ),
      body: PageBody(
        children: [
          TextField(
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
              hintText: 'Search food or cafés',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: FilterChip(
              label: const Text('Open now'),
              selected: _openOnly,
              onSelected: (value) => setState(() => _openOnly = value),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            query.isEmpty ? 'Cafés on campus' : 'Search results',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          if (results.isEmpty)
            const Panel(child: Text('No cafés match your search.')),
          for (final cafe in results) ...[
            CafeCard(
              cafe,
              query: cafe.name.toLowerCase().contains(query)
                  ? ''
                  : _query.trim(),
            ),
            const SizedBox(height: 9),
          ],
        ],
      ),
      bottomNavigationBar: const CampusNav(0),
    );
  }
}
