import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/source_controller.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart' as mock;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _ReadOnly extends InMemorySharedPreferencesStore {
  _ReadOnly() : super.empty();
  @override
  Future<bool> setValue(String valueType, String key, Object value) async =>
      false;
}

class _Client extends mock.Mock implements HttpClient {}

class _Dex extends Fake implements SourceTransport {
  _Dex({this.timeoutOnce = false, this.empty = false});
  final bool timeoutOnce, empty;
  final calls = <Uri>[];
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    calls.add(url);
    if (timeoutOnce && calls.length == 1) throw SourceTimeout(url.host);
    if (empty) return (url: url, bytes: utf8.encode('{"data":[]}'));
    if (url.queryParameters['limit'] != '1') {
      throw SourceTimeout(url.host);
    }
    return (
      url: url,
      bytes: utf8.encode(
        '{"data":[{"id":"lune","attributes":{"title":{"fr":"Lune"}}}]}',
      ),
    );
  }
}

class _Network extends Fake implements SourceTransport {
  bool online = true;
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    if (!online || url.host != 'books.example.org') {
      throw const SourceException('Indisponible');
    }
    return (
      url: url,
      bytes: utf8.encode(
        '{"shelves":[{"title":"À lire","books":[{"id":"lune","title":"La Lune","chapters":[{"id":"1","title":"Départ","pages":["1.jpg"]}]}]}]}',
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final source = ReadingSource(
    id: 'lune',
    name: 'Atelier',
    language: 'fr',
    url: Uri.parse('https://books.example.org/catalog.json'),
    kind: SourceKind.json,
  );
  ProviderContainer start([SourceTransport? network]) {
    final container = ProviderContainer(
      overrides: [
        sourceTransportProvider.overrideWithValue(network ?? _Network()),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  setUp(() => SharedPreferences.setMockInitialValues({}));
  final dex = ReadingSource(
    id: 'mihon-4505830566611664829',
    name: 'MangaDex',
    language: 'fr',
    kind: SourceKind.mangadex,
    url: Uri.parse('https://mangadex.org'),
  );
  test(
    'MangaDex FR : vérifie un titre sans charger les deux rangées',
    () async {
      final network = _Dex();
      final app = start(network);
      await app.read(sourcesProvider.notifier).install(dex);
      expect(network.calls.single.queryParameters, {
        'limit': '1',
        'availableTranslatedLanguage[]': 'fr',
      });
      expect((await start().read(sourcesProvider.future)).single.id, dex.id);
    },
  );
  test(
    'MangaDex FR : après deux délais, indique le serveur et ne conserve rien',
    () async {
      final app = start(HttpSourceTransport());
      final client = _Client();
      mock.registerFallbackValue(Uri.parse('https://example.org'));
      mock
          .when(() => client.openUrl('GET', mock.any()))
          .thenThrow(TimeoutException('connexion'));
      await HttpOverrides.runZoned(() async {
        await expectLater(
          app.read(sourcesProvider.notifier).install(dex),
          throwsA(
            isA<SourceException>().having(
              (e) => e.message,
              'message',
              contains('api.mangadex.org'),
            ),
          ),
        );
      }, createHttpClient: (_) => client);
      mock.verify(() => client.openUrl('GET', mock.any())).called(2);
      expect(await start().read(sourcesProvider.future), isEmpty);
    },
  );
  test(
    'MangaDex FR : une deuxième tentative suffit après un délai isolé',
    () async {
      final network = _Dex(timeoutOnce: true);
      final app = start(network);
      await app.read(sourcesProvider.notifier).install(dex);
      expect(network.calls, hasLength(2));
      expect(app.read(activeSourcesProvider).single.id, dex.id);
    },
  );
  test('MangaDex FR : une réponse vide ne valide pas la source et ne déclenche pas de nouvel essai', () async {
    final network = _Dex(empty: true);
    final app = start(network);
    await expectLater(
      app.read(sourcesProvider.notifier).install(dex),
      throwsA(isA<SourceException>()),
    );
    expect(network.calls, hasLength(1));
    expect(app.read(activeSourcesProvider), isEmpty);
  });
  test('une écriture refusée ne laisse aucune installation en cache', () async {
    SharedPreferencesStorePlatform.instance = _ReadOnly();
    final app = start();
    await app.read(sourcesProvider.future);
    await expectLater(
      app.read(sourcesProvider.notifier).install(source),
      throwsA(isA<SourceException>()),
    );
    expect(await start().read(sourcesProvider.future), isEmpty);
  });
  test(
    'une réinstallation revalide le catalogue même après mise en cache',
    () async {
      final app = start();
      await app.read(sourcesProvider.future);
      final controller = app.read(sourcesProvider.notifier);
      await controller.install(source);
      await controller.remove(source.id);
      (app.read(sourceTransportProvider) as _Network).online = false;
      await expectLater(
        controller.install(source),
        throwsA(isA<SourceException>()),
      );
      expect(app.read(activeSourcesProvider), isEmpty);
    },
  );
  test('installation validée, doublon ignoré, désactivation et suppression persistantes', () async {
    final app = start();
    await app.read(sourcesProvider.future);
    final controller = app.read(sourcesProvider.notifier);
    await controller.install(source);
    expect(app.read(activeSourcesProvider).single.name, 'Atelier');
    await expectLater(
      controller.install(source),
      throwsA(isA<SourceException>()),
    );
    await controller.setEnabled('lune', false);
    expect(app.read(activeSourcesProvider), isEmpty);
    final reopened = start();
    expect(
      (await reopened.read(sourcesProvider.future)).single.enabled,
      isFalse,
    );
    await reopened.read(sourcesProvider.notifier).setEnabled('lune', true);
    expect(reopened.read(activeSourcesProvider).single.id, 'lune');
    await reopened.read(sourcesProvider.notifier).remove('lune');
    expect(await start().read(sourcesProvider.future), isEmpty);
  });
  test(
    'un catalogue indisponible ne modifie pas les sources existantes',
    () async {
      final app = start();
      await app.read(sourcesProvider.future);
      final controller = app.read(sourcesProvider.notifier);
      await controller.install(source);
      final bad = ReadingSource.fromJson({
        ...source.toJson(),
        'id': 'autre',
        'url': 'https://offline.example.org',
      });
      await expectLater(
        controller.install(bad),
        throwsA(isA<SourceException>()),
      );
      expect((await start().read(sourcesProvider.future)).single.id, 'lune');
    },
  );
}
