import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'sample_data.dart';

typedef RemovedCafe = ({Cafe cafe, int index});

final cafeCatalogProvider = NotifierProvider<CafeCatalog, List<Cafe>>(
  CafeCatalog.new,
);

final cafeProvider = Provider.autoDispose.family<Cafe?, String>((ref, id) {
  return ref
      .watch(cafeCatalogProvider)
      .where((cafe) => cafe.id == id)
      .firstOrNull;
});

class CafeCatalog extends Notifier<List<Cafe>> {
  int _nextId = 1;

  @override
  List<Cafe> build() => sampleCafes;

  void add({required String name, required String location}) {
    final cafe = Cafe(
      'cafe-${_nextId++}',
      name.trim(),
      location.trim(),
      false,
      0,
    );
    state = List.unmodifiable([cafe, ...state]);
  }

  void update(String id, {required String name, required String location}) {
    state = List.unmodifiable([
      for (final cafe in state)
        if (cafe.id == id)
          cafe.copyWith(name: name.trim(), location: location.trim())
        else
          cafe,
    ]);
  }

  void toggleFavorite(String id) {
    state = List.unmodifiable([
      for (final cafe in state)
        if (cafe.id == id) cafe.copyWith(favorite: !cafe.favorite) else cafe,
    ]);
  }

  RemovedCafe? remove(String id) {
    final index = state.indexWhere((cafe) => cafe.id == id);
    if (index < 0) return null;
    final cafe = state[index];
    state = List.unmodifiable([...state.take(index), ...state.skip(index + 1)]);
    return (cafe: cafe, index: index);
  }

  void restore(RemovedCafe entry) {
    if (state.any((cafe) => cafe.id == entry.cafe.id)) return;
    final restored = [...state]
      ..insert(entry.index.clamp(0, state.length), entry.cafe);
    state = List.unmodifiable(restored);
  }
}
