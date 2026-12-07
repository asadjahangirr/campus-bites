import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cafe.dart';
import 'cafe_repository.dart';
import 'demo_cafe_repository.dart';
import 'firestore_cafe_repository.dart';

const useFirebaseCatalog = bool.fromEnvironment('USE_FIREBASE');

final cafeRepositoryProvider = FutureProvider<CafeRepository>((ref) async {
  if (useFirebaseCatalog) return FirestoreCafeRepository.connect();
  final repo = DemoCafeRepository();
  ref.onDispose(() => unawaited(repo.dispose()));
  return repo;
}, retry: (_, _) => null);

final cafeCatalogProvider = StreamProvider<List<Cafe>>((ref) async* {
  final repo = await ref.watch(cafeRepositoryProvider.future);
  yield* repo.watchAll();
}, retry: (_, _) => null);

final cafeProvider = Provider.autoDispose.family<AsyncValue<Cafe?>, String>((
  ref,
  id,
) {
  return ref
      .watch(cafeCatalogProvider)
      .whenData((cafes) => cafes.where((cafe) => cafe.id == id).firstOrNull);
});
