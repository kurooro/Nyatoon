import 'dart:convert';

import 'package:nyatoon/core/di/providers.dart';
import 'package:nyatoon/core/router/app_router.dart';
import 'package:nyatoon/core/theme/app_theme.dart';
import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/source_controller.dart';
import 'package:nyatoon/features/sources/sources_screen.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:nyatoon/features/sync/sync_status.dart';
import 'package:nyatoon/shared/widgets/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Web extends Fake implements SourceTransport {
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async => (
    url: url,
    bytes: utf8.encode(switch (url.path) {
      '/source.json' => '{"nyanim":1,"id":"atelier","name":"Manga Scantrad","language":"fr","kind":"json","url":"catalog.json"}',
      '/catalog.json' => '{"shelves":[{"title":"Nouveautés","books":[{"id":"a","title":"Lune","chapters":[{"id":"1","title":"Départ","pages":["a.jpg"]}]}]}]}',
      _ => throw StateError(url.toString()),
    }),
  );
}

void main() {
  testWidgets('changer de source ferme la fiche du catalogue précédent', (
    t,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final routing = ProviderContainer(
      overrides: [
        authStateProvider.overrideWithValue(true),
        needsOnboardingProvider.overrideWith((_) => false),
      ],
    );
    addTearDown(routing.dispose);
    final router = routing.read(routerProvider)..go('/sources/atelier');
    final content = ProviderContainer(
      overrides: [
        authStateProvider.overrideWithValue(false),
        syncStatusProvider.overrideWith(
          (_) => Stream.value(
            const SyncStatus(pending: 0, health: SyncHealth.idle),
          ),
        ),
        sourceTransportProvider.overrideWithValue(_Web()),
      ],
    );
    addTearDown(content.dispose);
    await content.read(sourcesProvider.future);
    for (final id in ['atelier', 'dessin']) {
      await content
          .read(sourcesProvider.notifier)
          .install(
            ReadingSource(
              id: id,
              name: id,
              language: 'fr',
              url: Uri.parse('https://books.example.org/catalog.json'),
              kind: SourceKind.json,
            ),
          );
    }
    await t.pumpWidget(
      UncontrolledProviderScope(
        container: content,
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Lune'));
    await t.pumpAndSettle();
    expect(find.text('Chapitres'), findsOneWidget);
    router.go('/sources/dessin');
    await t.pumpAndSettle();
    expect(find.text('Chapitres'), findsNothing);
    expect(find.text('dessin'), findsWidgets);
  });
  for (final width in [1366, 390, 320]) {
    testWidgets('installation par lien et navigation à $width px', (t) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = Size(width.toDouble(), 900);
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final router = GoRouter(
        initialLocation: '/settings/sources',
        routes: [
          ShellRoute(
            builder: (_, _, child) => AppShell(child: child),
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, _) => const Text('Bienvenue'),
              ),
              GoRoute(
                path: '/settings/sources',
                builder: (_, _) => const SourcesScreen(),
              ),
              GoRoute(
                path: '/sources/:id',
                builder: (_, state) =>
                    Text('Catalogue ${state.pathParameters['id']}'),
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWithValue(false),
            syncStatusProvider.overrideWith(
              (_) => Stream.value(
                const SyncStatus(pending: 0, health: SyncHealth.idle),
              ),
            ),
            sourceTransportProvider.overrideWithValue(_Web()),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            routerConfig: router,
            builder: (ctx, child) => MediaQuery(
              data: MediaQuery.of(
                ctx,
              ).copyWith(textScaler: TextScaler.linear(width == 320 ? 2 : 1)),
              child: child!,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      await t.enterText(
        find.byType(TextField).first,
        'https://books.example.org/source.json',
      );
      Future<void> tap(String label) async {
        if (find.text(label).evaluate().isEmpty) {
          await t.scrollUntilVisible(
            find.text(label),
            250,
            scrollable: find.byType(Scrollable).first,
          );
        }
        final item = find.text(label).first;
        await t.ensureVisible(item);
        await t.pumpAndSettle();
        await t.tap(item);
        await t.pumpAndSettle();
      }

      await tap('Analyser');
      await tap('Installer');
      router.go('/home');
      await t.pumpAndSettle();
      if (width < 700) {
        await t.tap(find.byIcon(Icons.expand_more_rounded).first);
        await t.pumpAndSettle();
      }
      await tap('Manga Scantrad');
      expect(find.text('Catalogue atelier'), findsOneWidget);
      final scope = ProviderScope.containerOf(
        t.element(find.byType(AppShell)),
        listen: false,
      );
      final controller = scope.read(sourcesProvider.notifier);
      final first = scope.read(activeSourcesProvider).single;
      for (final language in ['en', 'es', 'it']) {
        await controller.install(
          ReadingSource.fromJson({
            ...first.toJson(),
            'id': language,
            'language': language,
          }),
        );
      }
      await t.pumpAndSettle();
      await t.tap(find.byIcon(Icons.expand_more_rounded).first);
      await t.pumpAndSettle();
      await tap('Manga Scantrad · IT');
      expect(find.text('Catalogue it'), findsOneWidget);
      await controller.setEnabled('it', false);
      router.go('/home');
      await t.pumpAndSettle();
      final menu = find.byIcon(Icons.expand_more_rounded);
      if (menu.evaluate().isNotEmpty) {
        await t.tap(menu.first);
        await t.pumpAndSettle();
      }
      expect(find.text('Manga Scantrad · IT'), findsNothing);
      expect(find.text('Manga Scantrad · FR'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }
}
