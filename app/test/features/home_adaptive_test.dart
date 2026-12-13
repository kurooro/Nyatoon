import 'dart:async';

import 'package:nyatoon/core/di/providers.dart';
import 'package:nyatoon/core/result.dart';
import 'package:nyatoon/core/theme/app_theme.dart';
import 'package:nyatoon/data/remote/api_client.dart';
import 'package:nyatoon/domain/entities/anime.dart';
import 'package:nyatoon/domain/entities/continue_watching.dart';
import 'package:nyatoon/domain/entities/user_anime_state.dart';
import 'package:nyatoon/domain/repositories/sync_repository.dart';
import 'package:nyatoon/domain/repositories/catalog_repository.dart';
import 'package:nyatoon/features/catalog/catalog_controller.dart';
import 'package:nyatoon/features/catalog/widgets/library_action.dart';
import 'package:nyatoon/features/home/home_controller.dart';
import 'package:nyatoon/features/home/home_screen.dart';
import 'package:nyatoon/features/home/widgets/hero_carousel.dart';
import 'package:nyatoon/features/home/widgets/continue_watching_rail.dart';
import 'package:nyatoon/shared/widgets/media/smart_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repository extends Mock implements HomeRepository {}

class _Catalog extends Mock implements CatalogRepository {}

class _Session extends Mock implements AccountSession {}

AnimeCard premium(
  String id, {
  bool? uhd = true,
  int minutes = 24,
  double? score = 9.1,
  String? logo = 'demo://logo',
  String synopsis = 'Une île.',
}) => AnimeCard(
  id: id,
  canonicalTitle: 'Titre $id',
  kind: 'tv',
  status: 'finished',
  bannerImageUrl: 'demo://$id',
  bannerUhd: uhd,
  logoImageUrl: logo,
  durationMinutes: minutes,
  averageScore: score,
  synopsis: synopsis,
);

const cards = [
  AnimeCard(
    id: 'a',
    canonicalTitle: 'Le voyage au-delà des nuages',
    kind: 'tv',
    status: 'finished',
    genres: ['Aventure', 'Fantastique'],
    synopsis: 'Une invitation à découvrir les îles au-delà des nuages.',
    coverImageUrl: 'https://art.invalid/affiche',
  ),
  AnimeCard(
    id: 'b',
    canonicalTitle: 'Clair de lune',
    kind: 'film',
    status: 'finished',
    bannerImageUrl: 'https://art.invalid/bandeau',
    synopsis: 'Une nuit au bord de la mer.',
  ),
];

Future<void> mount(
  WidgetTester t,
  Widget child, {
  Size size = const Size(1400, 900),
  double scale = 1,
  bool reduced = false,
  bool light = false,
  List<Override> overrides = const [],
}) async {
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        animeStateProvider.overrideWith((ref, id) => Stream.value(null)),
        ...overrides,
      ],
      child: MaterialApp(
        theme: light ? AppTheme.light() : AppTheme.dark(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(scale),
            disableAnimations: reduced,
          ),
          child: child!,
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await t.pumpAndSettle();
}

void main() {
  test('notes sur dix, corrections historiques et absence de vote', () {
    expect(ratingLabel(8.823), '8.8');
    expect(ratingLabel(88), '8.8');
    expect(ratingLabel(10), '10.0');
    for (final invalid in [0.0, null, double.nan, -1.0, 101.0]) {
      expect(ratingLabel(invalid), isNull);
    }
  });
  testWidgets(
    'le titre visible récupère son résumé sans précharger toute la rotation',
    (t) async {
      final catalog = _Catalog();
      const empty = AnimeCard(
        id: 'missing',
        canonicalTitle: 'Nouvelle série',
        kind: 'tv',
        status: 'finished',
        bannerImageUrl: 'demo://missing',
      );
      when(() => catalog.getAnime('missing')).thenAnswer(
        (_) async => const Result.ok(
          Anime(
            id: 'missing',
            canonicalTitle: 'Nouvelle série',
            kind: 'tv',
            status: 'finished',
            episodes: [],
            synopsis: 'Texte de la fiche.',
          ),
        ),
      );
      await mount(
        t,
        ListView(
          children: [
            HeroCarousel(
              items: [empty, ...cards],
              onPlay: (_) {},
              onOpen: (_) {},
            ),
          ],
        ),
        overrides: [
          catalogRepositoryProvider.overrideWithValue(catalog),
          accountSessionProvider.overrideWithValue(_Session()),
        ],
      );
      expect(find.text('Texte de la fiche.'), findsOneWidget);
      verify(() => catalog.getAnime('missing')).called(1);
      verifyNoMoreInteractions(catalog);
    },
  );
  test('un rejet enregistré résiste au retour tardif du profil et au redémarrage hors ligne', () async {
    SharedPreferences.setMockInitialValues({});
    final catalog = _Catalog();
    final pending = Completer<Result<TasteSelection, AppFailure>>();
    when(catalog.getTaste).thenAnswer((_) => pending.future);
    final controller = HeroTasteController('compte-a', catalog);
    await Future<void>.delayed(Duration.zero);
    await controller.updateTaste(TasteSelection(disliked: [cards.last]));
    pending.complete(const Result.ok(TasteSelection()));
    await Future<void>.delayed(Duration.zero);
    controller.dispose();
    when(catalog.getTaste)
        .thenAnswer((_) async => Result.err(AppFailure.network('hors ligne')));
    final container = ProviderContainer(
      overrides: [
        heroTasteProvider.overrideWith(
          (_) => HeroTasteController('compte-a', catalog),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(heroTasteProvider);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(heroTasteProvider)?.disliked, {'b'});
  });

  test(
    'les tendances filtrées s’affichent avant la réponse du profil distant',
    () async {
      SharedPreferences.setMockInitialValues({
        'hero.taste.compte-b': <String>['-b'],
      });
      final catalog = _Catalog();
      final pending = Completer<Result<TasteSelection, AppFailure>>();
      when(catalog.getTaste).thenAnswer((_) => pending.future);
      final container = ProviderContainer(
        overrides: [
          heroTasteProvider.overrideWith(
            (_) => HeroTasteController('compte-b', catalog),
          ),
          homeSectionsProvider.overrideWith(
            (_) => Stream.value([
              HomeSection(
                key: 'top_month',
                title: 'Top',
                items: [premium('a'), premium('b')],
              ),
            ]),
          ),
          continueWatchingProvider.overrideWith((_) => Stream.value([])),
        ],
      );
      addTearDown(container.dispose);
      await container.read(homeSectionsProvider.future);
      final visible = <List<String>>[];
      container.listen(
        heroItemsProvider,
        (_, items) => visible.add(items.map((card) => card.id).toList()),
        fireImmediately: true,
      );
      await Future<void>.delayed(Duration.zero);
      await container.pump();
      expect(visible.expand((ids) => ids), isNot(contains('b')));
      expect(visible.last, ['a']);
      pending.complete(Result.ok(TasteSelection(disliked: [cards.first])));
      await Future<void>.delayed(Duration.zero);
      await container.pump();
      expect(visible.last, ['b']);
    },
  );
  testWidgets('style A : texte sans contour et pagination dans les 70 %', (
    t,
  ) async {
    final summary = 'Un long voyage à travers les nuages. ' * 14;
    final card = AnimeCard(
      id: 'c',
      canonicalTitle: 'Nuages',
      kind: 'tv',
      status: 'finished',
      bannerImageUrl: 'demo://nuages',
      averageScore: 9.1,
      durationMinutes: 24,
      synopsis: summary,
    );
    await mount(
      t,
      ListView(
        children: [
          HeroCarousel(items: [card, ...cards], onPlay: (_) {}, onOpen: (_) {}),
        ],
      ),
      size: const Size(1440, 900),
    );
    final image = t.getRect(find.byType(SmartImage));
    expect(image.height, closeTo(630, 1));
    expect(find.textContaining('24 min'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'Note : 9\.1 sur 10')),
      findsOneWidget,
    );
    final title = t.widget<Text>(find.text('Nuages')).style!;
    expect(title.shadows, isNull);
    expect(title.fontSize, closeTo(59, 1));
    expect(
      t.getRect(find.text(summary)).left - image.left,
      closeTo(image.width * .04, 1),
    );
    expect(
      t.getSize(find.text(summary)).width,
      lessThanOrEqualTo(image.width * .38 + 1),
    );
    expect(t.widget<Text>(find.text(summary)).style!.height, 1.52);
    expect(find.text('1 / 3'), findsNothing);
    expect(find.byTooltip('Choisir une œuvre, 1 sur 3'), findsOneWidget);
    expect(
      t.getRect(find.byTooltip('Œuvre suivante')).bottom,
      lessThanOrEqualTo(image.bottom),
    );
  });

  test('les tendances passent avant les suggestions hors classement', () async {
    final top = List.generate(8, (i) => premium('$i'));
    final container = ProviderContainer(
      overrides: [
        homeSectionsProvider.overrideWith(
          (_) => Stream.value([
            HomeSection(
              key: 'for_you',
              title: 'Pour vous',
              items: [cards.last, top[2]],
            ),
            HomeSection(key: 'top_month', title: 'Top', items: top),
          ]),
        ),
        continueWatchingProvider.overrideWith((_) => Stream.value([])),
      ],
    );
    addTearDown(container.dispose);
    await container.read(homeSectionsProvider.future);
    final ids = container.read(heroItemsProvider).map((c) => c.id).toList();
    expect(ids.first, '2');
    expect(ids.toSet(), {'0', '1', '2', '3', '4', '5'});
    expect(ids, hasLength(6));
  });

  test('ni les affiches ni les fonds de résolution inconnue ne complètent le carrousel', () {
    final top = List.generate(
      7,
      (i) => AnimeCard(
        id: '$i',
        canonicalTitle: 'Titre $i',
        kind: 'tv',
        status: 'finished',
        coverImageUrl: 'demo://affiche/$i',
      ),
    );
    final result = rankHeroItems(
      [
        HomeSection(
          key: 'top_month',
          title: 'Top',
          items: [
            ...top,
            cards.last,
            premium('hd', uhd: false),
            premium('?', uhd: null),
            premium('time', minutes: 0),
            premium('score', score: 0),
            premium('logo', logo: null),
            premium('synopsis', synopsis: ' '),
          ],
        ),
        HomeSection(key: 'for_you', title: 'Pour vous', items: [cards.last]),
      ],
      loved: const {},
      disliked: {'1'},
      watching: const {},
    );
    expect(result, isEmpty);
  });

  test('les rejets restent exclus même sans bandeau et la reprise départage le top', () {
    final other = premium('c');
    final sections = [
      HomeSection(
        key: 'top_month',
        title: 'Top',
        items: [premium('a'), other, premium('b')],
      ),
      HomeSection(key: 'current_season', title: 'Saison', items: cards),
    ];
    final result = rankHeroItems(
      sections,
      loved: const {},
      disliked: {'b'},
      watching: {'c'},
    );
    expect(result.map((c) => c.id), ['c', 'a']);
    expect(
      rankHeroItems(
        sections,
        loved: {'c'},
        disliked: {'b'},
        watching: const {},
      ).first.id,
      'c',
    );
    expect(
      rankHeroItems(
        sections,
        loved: const {},
        disliked: {'b'},
        watching: const {},
      ).first.id,
      'a',
    );
  });

  for (final size in [
    const Size(320, 640),
    const Size(360, 720),
    const Size(1440, 1000),
  ]) {
    testWidgets('affiche entière et commandes à 200 % : $size', (t) async {
      String? played, opened, added, undone;
      await mount(
        t,
        ListView(
          children: [
            HeroCarousel(
              items: cards,
              onPlay: (c) => played = c.id,
              onOpen: (c) => opened = c.id,
            ),
          ],
        ),
        size: size,
        scale: 2,
        reduced: true,
        light: size.width >= 1000,
        overrides: [
          addToLibraryProvider.overrideWithValue((id) async {
            added = id;
            return Result.ok(
              LibraryChange(
                UserAnimeState(
                  animeId: id,
                  status: WatchStatus.planToWatch,
                  totalWatchTimeSeconds: 0,
                  episodesWatched: 0,
                  updatedAt: DateTime.utc(2025),
                ),
                undo: () async {
                  undone = id;
                  return const Result.ok(Unit.value);
                },
              ),
            );
          }),
        ],
      );
      expect(t.takeException(), isNull);
      final poster = find.byWidgetPredicate(
        (w) =>
            w is SmartImage &&
            w.url == cards.first.coverImageUrl &&
            w.fit == BoxFit.contain,
      );
      final rect = t.getRect(poster);
      expect(rect.width / rect.height, closeTo(2 / 3, .01));
      final title = t.getRect(find.text(cards.first.displayTitle));
      if (size.width < 600) {
        expect(rect.bottom, lessThanOrEqualTo(title.top));
      } else {
        expect(rect.left, greaterThanOrEqualTo(title.right));
      }
      for (final control in [
        find.text('Lire'),
        find.byIcon(Icons.info_outline_rounded),
        find.text('Ajouter à ma liste'),
      ]) {
        await t.ensureVisible(control);
        await t.pumpAndSettle();
        await t.tap(control);
        await t.pumpAndSettle();
      }
      expect([played, opened, added], ['a', 'a', 'a']);
      await t.tap(find.text('Annuler'));
      await t.pumpAndSettle();
      expect(undone, 'a');
      expect(find.text('Ajouter à ma liste'), findsOneWidget);
      final next = find.byTooltip('Œuvre suivante');
      await t.ensureVisible(next);
      await t.pumpAndSettle();
      expect(t.getSize(next).shortestSide, greaterThanOrEqualTo(48));
      await t.tap(next);
      await t.pumpAndSettle();
      expect(find.text(cards.last.displayTitle), findsOneWidget);
      expect(t.widget<LibraryAction>(find.byType(LibraryAction)).animeId, 'b');
      final banner = find.byWidgetPredicate(
        (w) => w is SmartImage && w.url == cards.last.bannerImageUrl,
      );
      expect(banner, findsOneWidget);
      final image = t.getRect(banner);
      expect(t.widget<SmartImage>(banner).fit, BoxFit.cover);
      for (final element in [
        find.text(cards.last.displayTitle),
        find.text(cards.last.synopsis!),
        find.text('Lire'),
        find.byType(LibraryAction),
        find.byTooltip('Œuvre suivante'),
      ]) {
        final bounds = t.getRect(element);
        expect(
          image.intersect(bounds),
          bounds,
          reason: '$element sur la bannière',
        );
      }
      final menu = find.byTooltip('Choisir une œuvre, 2 sur 2');
      await t.ensureVisible(menu);
      await t.pumpAndSettle();
      await t.tap(menu);
      await t.pumpAndSettle();
      await t.tap(
        find.widgetWithText(
          CheckedPopupMenuItem<String>,
          cards.first.displayTitle,
        ),
      );
      await t.pumpAndSettle();
      expect(find.byTooltip('Choisir une œuvre, 1 sur 2'), findsOneWidget);
    });
  }

  testWidgets('cadence personnalisée puis navigation manuelle sans rotation', (
    t,
  ) async {
    final enabled = ValueNotifier(true);
    addTearDown(enabled.dispose);
    await mount(
      t,
      ValueListenableBuilder(
        valueListenable: enabled,
        builder: (_, active, _) => ListView(
          children: [
            HeroCarousel(
              items: cards,
              onPlay: (_) {},
              onOpen: (_) {},
              interval: active ? const Duration(seconds: 15) : null,
            ),
          ],
        ),
      ),
    );
    await t.pump(Motion.carousel);
    expect(find.text(cards.first.displayTitle), findsOneWidget);
    await t.pump(const Duration(seconds: 6));
    await t.pumpAndSettle();
    expect(find.text(cards.last.displayTitle), findsOneWidget);
    enabled.value = false;
    await t.pumpAndSettle();
    await t.pump(const Duration(seconds: 16));
    expect(find.text(cards.last.displayTitle), findsOneWidget);
    expect(find.byTooltip('Suspendre le défilement'), findsNothing);
    await t.tap(find.byTooltip('Œuvre suivante'));
    await t.pumpAndSettle();
    expect(find.text(cards.first.displayTitle), findsOneWidget);
  });

  testWidgets('rotation, pause clavier et mouvement réduit', (t) async {
    final hero = ListView(
      children: [HeroCarousel(items: cards, onPlay: (_) {}, onOpen: (_) {})],
    );
    await mount(t, hero);
    await t.pump(Motion.carousel);
    await t.pumpAndSettle();
    expect(find.text(cards.last.displayTitle), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.tab);
    await t.pumpAndSettle();
    await t.pump(Motion.carousel);
    expect(find.text(cards.last.displayTitle), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.pumpAndSettle();
    expect(find.text(cards.first.displayTitle), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await mount(t, hero, reduced: true);
    await t.pump(Motion.carousel * 2);
    expect(find.text(cards.first.displayTitle), findsOneWidget);
  });

  testWidgets('changer d’œuvre garde l’annulation liée au premier titre', (
    t,
  ) async {
    String? undone;
    await mount(
      t,
      ListView(
        children: [HeroCarousel(items: cards, onPlay: (_) {}, onOpen: (_) {})],
      ),
      reduced: true,
      overrides: [
        addToLibraryProvider.overrideWithValue(
          (id) async => Result.ok(
            LibraryChange(
              UserAnimeState(
                animeId: id,
                status: WatchStatus.planToWatch,
                totalWatchTimeSeconds: 0,
                episodesWatched: 0,
                updatedAt: DateTime.utc(2025),
              ),
              undo: () async {
                undone = id;
                return const Result.ok(Unit.value);
              },
            ),
          ),
        ),
      ],
    );
    await t.tap(find.text('Ajouter à ma liste'));
    await t.pumpAndSettle();
    expect(find.text('À voir'), findsOneWidget);
    await t.tap(find.byTooltip('Œuvre suivante'));
    await t.pumpAndSettle();
    expect(find.text(cards.last.displayTitle), findsOneWidget);
    expect(find.text('Ajouter à ma liste'), findsOneWidget);
    await t.tap(find.text('Annuler'));
    await t.pumpAndSettle();
    expect(undone, cards.first.id);
    expect(find.text(cards.last.displayTitle), findsOneWidget);
  });

  testWidgets(
    'reprendre au clavier, ouvrir la fiche et marquer vu au toucher',
    (t) async {
      final item = ContinueWatchingItem(
        animeId: 'a',
        episodeId: 'ep',
        animeTitle: 'Clair de lune',
        seasonNumber: 1,
        episodeNumber: 2,
        progressSeconds: 30,
        durationSeconds: 1400,
        updatedAt: DateTime.utc(2025),
      );
      final actions = <String>[];
      await mount(
        t,
        ListView(
          children: [
            ContinueWatchingRail(
              items: [item],
              onResume: (i) => actions.add('reprise:${i.episodeId}'),
              onOpenAnime: (i) => actions.add('fiche:${i.animeId}'),
              onMarkWatched: (i) => actions.add('vu:${i.episodeId}'),
            ),
          ],
        ),
        size: const Size(360, 720),
      );
      await t.sendKeyEvent(LogicalKeyboardKey.tab);
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      await t.tap(find.text(item.animeTitle));
      final mark = find.byTooltip('Marquer comme vu');
      expect(t.getSize(mark).shortestSide, greaterThanOrEqualTo(48));
      await t.tap(mark);
      expect(actions, ['reprise:ep', 'fiche:a', 'vu:ep']);
    },
  );

  testWidgets(
    'premier chargement, erreur réseau, nouvel essai puis catalogue vide',
    (t) async {
      final repo = _Repository();
      final first = Completer<Result<List<HomeSection>, AppFailure>>();
      when(repo.refreshHome).thenAnswer((_) => first.future);
      when(repo.watchHomeSections).thenAnswer(
        (_) => Stream.value([
          const HomeSection(key: 'top_month', title: 'Top du mois'),
        ]),
      );
      when(repo.watchContinueWatching).thenAnswer((_) => Stream.value([]));
      await mount(
        t,
        const HomeScreen(),
        size: const Size(360, 540),
        scale: 2,
        overrides: [homeRepositoryProvider.overrideWithValue(repo)],
      );
      expect(find.text('Premier chargement du catalogue…'), findsOneWidget);
      expect(find.text('Réessayer'), findsNothing);
      first.complete(Result.err(AppFailure.network('Hors ligne')));
      await t.pumpAndSettle();
      expect(find.text('Catalogue indisponible'), findsOneWidget);
      when(repo.refreshHome).thenAnswer((_) async => const Result.ok([]));
      await t.ensureVisible(find.text('Réessayer'));
      await t.pumpAndSettle();
      await t.tap(find.text('Réessayer'));
      await t.pumpAndSettle();
      expect(find.text('Le catalogue est vide'), findsOneWidget);
      expect(t.takeException(), isNull);
    },
  );

  testWidgets(
    'le cache et la reprise restent accessibles hors ligne à 360 px',
    (t) async {
      var attempts = 0;
      final item = ContinueWatchingItem(
        animeId: 'a',
        episodeId: 'ep',
        animeTitle: cards.first.displayTitle,
        seasonNumber: 1,
        episodeNumber: 2,
        progressSeconds: 30,
        durationSeconds: 1400,
        updatedAt: DateTime.utc(2025),
      );
      await mount(
        t,
        const HomeScreen(),
        size: const Size(360, 720),
        scale: 2,
        reduced: true,
        overrides: [
          homeRefreshProvider.overrideWith((ref) async {
            if (++attempts == 1) throw AppFailure.network('Hors ligne');
          }),
          homeSectionsProvider.overrideWith(
            (ref) => Stream.value([
              const HomeSection(
                key: 'top_month',
                title: 'Les œuvres les plus regardées',
                items: cards,
              ),
            ]),
          ),
          continueWatchingProvider.overrideWith((ref) => Stream.value([item])),
        ],
      );
      await t.scrollUntilVisible(
        find.text('Réessayer'),
        150,
        scrollable: find.byType(Scrollable).first,
        maxScrolls: 12,
      );
      await t.tap(find.text('Réessayer'));
      await t.pumpAndSettle();
      expect(attempts, 2);
      expect(find.text('Réessayer'), findsNothing);
      await t.scrollUntilVisible(
        find.text('Continuer à regarder'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await t.scrollUntilVisible(
        find.text('Les œuvres les plus regardées'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      expect(find.text('Catalogue indisponible'), findsNothing);
    },
  );
}
