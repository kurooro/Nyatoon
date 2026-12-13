import 'dart:async';

import 'package:nyatoon/core/di/providers.dart';
import 'package:nyatoon/core/theme/app_theme.dart';
import 'package:nyatoon/data/remote/api_client.dart';
import 'package:nyatoon/features/settings/advanced/advanced_settings_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Client extends Mock implements ApiClient {}

void main() {
  const url = 'https://exemple.fr/rss';
  const feed = {
    'id': '1',
    'name': 'Ma sélection',
    'url': url,
    'enabled': true,
    'health_label': 'Jamais collecté',
  };
  late List<RequestOptions> requests;
  late List<Map<String, Object>> feeds;
  String? failure;
  late List<Map<String, Object>> rows;
  Completer<void>? waitPreview;
  Completer<void>? waitSave;

  setUp(() {
    requests = [];
    feeds = [];
    rows = [];
    failure = null;
    waitPreview = null;
    waitSave = null;
  });

  Future<void> open(WidgetTester t, {bool compact = false}) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = compact
        ? const Size(320, 700)
        : const Size(1100, 1000);
    addTearDown(t.view.resetPhysicalSize);
    addTearDown(t.view.resetDevicePixelRatio);
    final client = _Client();
    final dio = Dio();
    when(() => client.dio).thenReturn(dio);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) async {
          requests.add(r);
          final preview = r.path.endsWith('/preview');
          final save = !preview && r.method == 'POST';
          if (preview) await waitPreview?.future;
          if (save) await waitSave?.future;
          if (failure != null) {
            h.reject(
              DioException(
                requestOptions: r,
                response: Response(
                  requestOptions: r,
                  statusCode: 400,
                  data: {'detail': failure},
                ),
              ),
            );
            return;
          }
          if (save) feeds.add(feed);
          h.resolve(
            Response(
              requestOptions: r,
              statusCode: save ? 201 : 200,
              data: preview
                  ? {
                      'summary': 'Aperçu de ${r.data['url']}',
                      'items_seen': rows.length,
                      'rows': rows,
                    }
                  : save
                  ? feed
                  : feeds,
            ),
          );
        },
      ),
    );
    await t.pumpWidget(
      ProviderScope(
        overrides: [apiClientProvider.overrideWithValue(client)],
        child: MaterialApp(
          theme: AppTheme.light(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(compact ? 2 : 1)),
            child: child!,
          ),
          home: const Scaffold(body: AdvancedSettingsScreen()),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> tap(WidgetTester t, String label) async {
    final target = find.text(label);
    await t.ensureVisible(target);
    await t.pumpAndSettle();
    await t.tap(target);
    await t.pumpAndSettle();
  }

  Future<void> fill(WidgetTester t) async {
    await t.enterText(find.byType(TextField).first, ' Ma sélection ');
    await t.enterText(find.byType(TextField).last, ' $url ');
    await t.pumpAndSettle();
  }

  testWidgets('la liste en erreur propose un réessai sans exception brute', (
    t,
  ) async {
    failure = 'Service indisponible.';
    await open(t);
    expect(find.textContaining('DioException'), findsNothing);
    failure = null;
    feeds.add(feed);
    await tap(t, 'Réessayer');
    expect(find.text('Ma sélection'), findsOneWidget);
    expect(requests, hasLength(2));
  });

  testWidgets('une adresse invalide est expliquée avant toute requête', (
    t,
  ) async {
    await open(t);
    await t.enterText(find.byType(TextField).last, 'incorrect');
    await tap(t, 'Tester');
    expect(find.textContaining('https:// ou http://'), findsOneWidget);
    await tap(t, 'Enregistrer');
    expect(requests.where((r) => r.method == 'POST'), isEmpty);
  });

  testWidgets('le test affiche la raison du refus puis un aperçu lié à l’URL', (
    t,
  ) async {
    await open(t);
    await fill(t);
    failure = 'Domaine non autorisé.';
    await tap(t, 'Tester');
    expect(find.textContaining(failure!), findsOneWidget);
    failure = null;
    await tap(t, 'Tester');
    expect(find.text('Aperçu de $url'), findsOneWidget);
    expect(find.textContaining('Aucun élément'), findsOneWidget);
    await t.enterText(find.byType(TextField).last, '$url/2');
    await t.pumpAndSettle();
    expect(find.text('Aperçu de $url'), findsNothing);
  });

  testWidgets('le test accepte une adresse seule, l’ajout demande un nom', (
    t,
  ) async {
    await open(t);
    await t.enterText(find.byType(TextField).last, url);
    await tap(t, 'Tester');
    await tap(t, 'Enregistrer');
    expect(find.textContaining('2 à 128 caractères'), findsOneWidget);
    expect(find.text('Aperçu de $url'), findsOneWidget);
    expect(
      requests.where((r) => r.method == 'POST').single.path,
      '/api/settings/feeds/preview',
    );
  });

  testWidgets('changer d’adresse invalide aussi le test en vol', (t) async {
    await open(t);
    await fill(t);
    final pending = waitPreview = Completer<void>();
    await tap(t, 'Tester');
    expect(requests.last.path, '/api/settings/feeds/preview');
    await t.enterText(find.byType(TextField).last, '$url/2');
    await t.pumpAndSettle();
    waitPreview = null;
    expect(find.text('Tester'), findsOneWidget);
    await tap(t, 'Tester');
    pending.complete();
    await t.pumpAndSettle();
    expect(find.text('Aperçu de $url'), findsNothing);
    expect(find.text('Aperçu de $url/2'), findsOneWidget);
  });

  testWidgets(
    'l’échec conserve la saisie, le succès recharge et vide le formulaire',
    (t) async {
      await open(t);
      await fill(t);
      await tap(t, 'Tester');
      failure = 'Quota de flux atteint.';
      await tap(t, 'Enregistrer');
      expect(find.textContaining(failure!), findsOneWidget);
      failure = null;
      await tap(t, 'Enregistrer');
      expect(requests.last.method, 'GET');
      expect(requests[requests.length - 2].data, {
        'name': 'Ma sélection',
        'url': url,
      });
      expect(find.text('Flux enregistré.'), findsOneWidget);
      expect(find.text('Ma sélection'), findsOneWidget);
      expect(find.text('Aperçu de $url'), findsNothing);
      for (final field in t.widgetList<TextField>(find.byType(TextField))) {
        expect(field.controller!.text, isEmpty);
      }
    },
  );

  for (final refused in [false, true]) {
    testWidgets(
      'modifier le flux en cours d’envoi ignore le ${refused ? 'refus' : 'succès'} précédent',
      (t) async {
        await open(t);
        await fill(t);
        waitSave = Completer<void>();
        await tap(t, 'Enregistrer');
        expect(requests.last.data, {'name': 'Ma sélection', 'url': url});
        if (refused) {
          await t.enterText(find.byType(TextField).last, '$url/b');
          failure = 'Adresse A refusée.';
        } else {
          await t.enterText(find.byType(TextField).first, 'Deuxième sélection');
        }
        waitSave!.complete();
        await t.pumpAndSettle();
        expect(find.text('Flux enregistré.'), findsNothing);
        expect(find.textContaining('Adresse A refusée.'), findsNothing);
        expect(
          find.text(refused ? '$url/b' : 'Deuxième sélection'),
          findsOneWidget,
        );
        if (!refused) expect(find.text('Ma sélection'), findsOneWidget);
      },
    );
  }

  testWidgets(
    'fermer pendant un enregistrement ne réactive pas le contrôleur',
    (t) async {
      await open(t);
      await fill(t);
      waitSave = Completer<void>();
      await tap(t, 'Enregistrer');
      expect(requests.last.method, 'POST');
      await t.pumpWidget(const SizedBox.shrink());
      waitSave!.complete();
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    },
  );

  testWidgets(
    '320 px à 200 % : liste, aperçu et confirmation défilent sans débordement',
    (t) async {
      feeds.add(feed);
      rows.add({
        'raw_title': 'Exemple 01',
        'work_title': 'Une œuvre reconnue',
        'season': 1,
        'episode': 1,
        'language': 'fr',
        'resolution': '1080p',
        'codec': 'av1',
        'recognized': true,
        'note': 'Vérifier la saison.',
      });
      await open(t, compact: true);
      await fill(t);
      await tap(t, 'Tester');
      expect(find.text('Aperçu de $url'), findsOneWidget);
      expect(find.textContaining('Une œuvre reconnue'), findsOneWidget);
      expect(find.textContaining('Vérifier la saison.'), findsOneWidget);
      await tap(t, 'Réinitialiser');
      await tap(t, 'Annuler');
      expect(find.text('Aperçu de $url'), findsOneWidget);
      expect(t.takeException(), isNull);
    },
  );
}
