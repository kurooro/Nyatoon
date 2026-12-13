import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'json_adapter.dart';
import 'madara_adapter.dart';
import 'mangadex_adapter.dart';
import 'models.dart';
import 'source_importer.dart';
import 'transport.dart';

final sourceTransportProvider = Provider<SourceTransport>(
  (_) => HttpSourceTransport(),
);
final importerProvider = Provider(
  (ref) => SourceImporter(ref.watch(sourceTransportProvider)),
);
final adapterProvider = Provider.family<SourceAdapter, SourceKind>((ref, kind) {
  final http = ref.watch(sourceTransportProvider);
  return switch (kind) {
    SourceKind.json => JsonAdapter(http),
    SourceKind.mangadex => MangaDexAdapter(http),
    SourceKind.madara => MadaraAdapter(http),
  };
});

final sourcesProvider =
    AsyncNotifierProvider<SourcesController, List<ReadingSource>>(
      SourcesController.new,
    );
final activeSourcesProvider = Provider<List<ReadingSource>>((ref) {
  final sources = ref.watch(sourcesProvider).valueOrNull;
  return sources?.where((source) => source.enabled).toList(growable: false) ??
      const [];
});

class SourcesController extends AsyncNotifier<List<ReadingSource>> {
  static const _key = 'nyanim.sources.v1';
  bool _saving = false;

  @override
  Future<List<ReadingSource>> build() async {
    final prefs = await SharedPreferences.getInstance();
    final list = <ReadingSource>[];
    for (final row in prefs.getStringList(_key) ?? const <String>[]) {
      try {
        final item = jsonDecode(row);
        if (item is Map<String, dynamic>) {
          list.add(ReadingSource.fromJson(item));
        }
      } on FormatException {
        continue;
      } on SourceException {
        // Une entrée incompatible ne doit pas masquer les autres sources.
        continue;
      }
    }
    return List.unmodifiable(list);
  }

  Future<void> install(ReadingSource candidate) => _change((items) async {
    final source = ReadingSource.fromJson(candidate.toJson()).withEnabled(true);
    if (items.any((s) => s.id == source.id)) {
      throw const SourceException(
        'Cet identifiant de source est déjà installé.',
      );
    }
    final adapter = ref.read(adapterProvider(source.kind));
    if (adapter is JsonAdapter) adapter.invalidate(source.url);
    final shelves = adapter is MangaDexAdapter
        ? [await adapter.probe(source)]
        : await adapter.catalog(source);
    if (!shelves.any((s) => s.books.isNotEmpty)) {
      throw const SourceException(
        'Ce catalogue est vide ou incompatible avec Nyanim.',
      );
    }
    return [...items, source];
  });

  Future<void> setEnabled(String id, bool enabled) => _change(
    (items) async => [
      for (final s in items) s.id == id ? s.withEnabled(enabled) : s,
    ],
  );

  Future<void> remove(String id) =>
      _change((items) async => items.where((s) => s.id != id).toList());

  Future<void> _change(
    Future<List<ReadingSource>> Function(List<ReadingSource>) update,
  ) async {
    if (_saving) {
      throw const SourceException('Une modification est déjà en cours.');
    }
    _saving = true;
    try {
      final next = await update(await future);
      final prefs = await SharedPreferences.getInstance();
      try {
        final ok = await prefs.setStringList(_key, [
          for (final s in next) jsonEncode(s.toJson()),
        ]);
        if (!ok) throw StateError('Écriture refusée');
      } catch (_) {
        // SharedPreferences met son cache à jour avant la réponse native.
        await prefs.reload();
        throw const SourceException(
          'Impossible d’enregistrer les sources sur cet appareil.',
        );
      }
      state = AsyncData(List.unmodifiable(next));
    } finally {
      _saving = false;
    }
  }
}
