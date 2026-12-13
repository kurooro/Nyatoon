import 'dart:async';
import 'dart:ui' as ui;

import 'package:nyatoon/core/theme/app_theme.dart';
import 'package:nyatoon/features/home/widgets/home_rail.dart';
import 'package:nyatoon/features/sources/catalog_screen.dart';
import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/source_controller.dart';
import 'package:nyatoon/features/sources/source_image.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:nyatoon/shared/widgets/media/media_rail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _source = ReadingSource(
  id: 'lune',
  name: 'Éditions de la lune',
  language: 'fr',
  url: Uri.parse('https://lune.example/catalogue'),
  kind: SourceKind.json,
  mode: ReadingMode.webtoon,
);
final _installed = StateProvider<List<ReadingSource>>((_) => [_source]);

class _Registry extends SourcesController {
  @override
  Future<List<ReadingSource>> build() async => ref.watch(_installed);
}

final _images = [
  for (var i = 1; i <= 3; i++) Uri.parse('https://lune.example/$i.png'),
];

class _Unavailable extends Fake implements SourceTransport {
  final calls = <Uri>[];
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    calls.add(url);
    throw const SourceException('Aucune image');
  }
}

class _Illustration extends Fake implements SourceTransport {
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    final image = await createTestImage(width: 600, height: 900);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return (url: url, bytes: bytes!.buffer.asUint8List());
  }
}

class _Adapter implements SourceAdapter {
  Uri? cover;
  final queries = <String>[];
  final opened = <String>[];
  var pageRequests = 0;
  var failPages = false;
  var section = 'Nouveautés';
  Completer<List<Shelf>>? pending;

  @override
  Future<List<Shelf>> catalog(ReadingSource source, {String query = ''}) async {
    queries.add(query);
    if (pending != null) return pending!.future;
    final books = [
      Book(
        cover: cover,
        id: 'a',
        title: 'Éclipse',
        description: 'La nuit tombe.',
        mode: ReadingMode.manga,
      ),
      const Book(id: 'b', title: 'Aurore'),
    ];
    return [
      Shelf(
        title: section,
        books: books.where((b) => b.title.contains(query)).toList(),
      ),
    ];
  }

  @override
  Future<List<Chapter>> chapters(
    ReadingSource source,
    Book book, {
    bool Function()? isActive,
  }) async {
    opened.add(book.id);
    return const [Chapter(id: '1', title: 'Chapitre 1')];
  }

  @override
  Future<List<Uri>> pages(
    ReadingSource source,
    Book book,
    Chapter chapter,
  ) async {
    pageRequests++;
    if (failPages) throw const SourceException('Chapitre inaccessible.');
    return _images;
  }
}

Future<ProviderContainer> _pump(
  WidgetTester t,
  _Adapter adapter, {
  double scale = 1,
  bool active = true,
  SourceTransport? transport,
}) async {
  final container = ProviderContainer(
    overrides: [
      sourcesProvider.overrideWith(_Registry.new),
      if (transport != null)
        sourceTransportProvider.overrideWithValue(transport),
      adapterProvider(SourceKind.json).overrideWithValue(adapter),
    ],
  );
  addTearDown(container.dispose);
  if (transport == null) {
    final size = t.view.physicalSize.width / t.view.devicePixelRatio;
    for (final url in _images) {
      final key =
          await SourceImage(
            url,
            container.read(sourceTransportProvider),
            size,
          ).obtainKey(
            ImageConfiguration(devicePixelRatio: t.view.devicePixelRatio),
          );
      final image = (await t.runAsync(
        () => createTestImage(width: 4, height: 6),
      ))!;
      imageCache.putIfAbsent(
        key,
        () =>
            OneFrameImageStreamCompleter(Future.value(ImageInfo(image: image))),
      );
      addTearDown(() => imageCache.evict(key));
    }
  }
  if (!active) container.read(_installed.notifier).state = [];
  await t.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.dark(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: Scaffold(
          body: Stack(
            children: [
              Navigator(
                onGenerateRoute: (_) => MaterialPageRoute<void>(
                  builder: (_) => const SourceCatalogScreen(sourceId: 'lune'),
                ),
              ),
              const Text('Barre'),
            ],
          ),
        ),
      ),
    ),
  );
  await t.pumpAndSettle();
  return container;
}

Future<void> _tap(WidgetTester t, Finder target) async {
  await t.ensureVisible(target);
  await t.pumpAndSettle();
  await t.tap(target);
  await t.pumpAndSettle();
}

void main() {
  testWidgets(
    'le décodage réduit une illustration en conservant ses proportions',
    (t) async {
      final provider = SourceImage(_images.first, _Illustration(), 144);
      await t.runAsync(() async {
        final stream = provider.resolve(
          const ImageConfiguration(devicePixelRatio: 1),
        );
        final dimensions = Completer<Size>();
        final listener = ImageStreamListener((info, _) {
          dimensions.complete(
            Size(info.image.width.toDouble(), info.image.height.toDouble()),
          );
          info.dispose();
        }, onError: dimensions.completeError);
        stream.addListener(listener);
        expect(await dimensions.future, const Size(192, 288));
        stream.removeListener(listener);
        await provider.evict();
      });
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'couvertures et pages utilisent le transport borné et une page peut être relancée',
    (t) async {
      final network = _Unavailable();
      final adapter = _Adapter()
        ..cover = Uri.parse('https://lune.example/cover.jpg');
      await _pump(t, adapter, transport: network);
      expect(network.calls, contains(adapter.cover));
      await _tap(t, find.text('Éclipse'));
      await _tap(t, find.text('Chapitre 1'));
      expect(find.text('Page 1 indisponible.'), findsOneWidget);
      await _tap(t, find.text('Réessayer').first);
      expect(network.calls.where((url) => url == _images.first), hasLength(2));
    },
  );

  testWidgets('source absente ou désactivée : aucune requête', (t) async {
    final adapter = _Adapter();
    final container = await _pump(t, adapter, active: false);
    expect(find.textContaining('indisponible'), findsOneWidget);
    container.read(_installed.notifier).state = [_source.withEnabled(false)];
    await t.pumpAndSettle();
    expect(adapter.queries, isEmpty);
    expect(find.byType(HomeRail), findsNothing);
  });

  testWidgets('longue rubrique sur ordinateur et recherche sans résultat', (
    t,
  ) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(1080, 680);
    addTearDown(t.view.reset);
    final adapter = _Adapter()..section = 'Nos nouveautés du mois ' * 8;
    await _pump(t, adapter);
    expect(find.byType(MediaRail), findsOneWidget);
    expect(t.takeException(), isNull);
    await t.enterText(find.byType(TextField), 'Nuit');
    await _tap(t, find.byTooltip('Rechercher'));
    expect(find.text('Aucun résultat.'), findsOneWidget);
    await _tap(t, find.byTooltip('Effacer la recherche'));
    expect(find.text('Aurore'), findsOneWidget);
  });

  testWidgets('une réponse tardive ne réaffiche pas un catalogue désactivé', (
    t,
  ) async {
    final adapter = _Adapter();
    final container = await _pump(t, adapter);
    adapter.pending = Completer<List<Shelf>>();
    await t.enterText(find.byType(TextField), 'Nuit');
    await t.testTextInput.receiveAction(TextInputAction.search);
    await t.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    container.read(_installed.notifier).state = [_source.withEnabled(false)];
    await t.pumpAndSettle();
    adapter.pending!.complete(const [
      Shelf(
        title: 'Résultats',
        books: [Book(id: 'n', title: 'Nuit')],
      ),
    ]);
    await t.pumpAndSettle();
    expect(find.textContaining('indisponible'), findsOneWidget);
    expect(find.byType(HomeRail), findsNothing);
  });

  testWidgets(
    'recherche, fiche et retour conservent les résultats sur petit écran',
    (t) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = const Size(320, 540);
      addTearDown(t.view.reset);
      final adapter = _Adapter();
      await _pump(t, adapter, scale: 2);
      expect(find.byType(HomeRail), findsOneWidget);
      expect(adapter.opened, isEmpty);
      await t.enterText(find.byType(TextField), '  clip  ');
      await t.testTextInput.receiveAction(TextInputAction.search);
      await t.pumpAndSettle();
      expect(find.text('Aurore'), findsNothing);
      await _tap(t, find.text('Éclipse'));
      expect(adapter.opened, ['a']);
      expect(find.text('La nuit tombe.'), findsOneWidget);
      expect(find.text('Barre'), findsOneWidget);
      expect(adapter.pageRequests, 0);
      await t.scrollUntilVisible(find.text('Chapitre 1'), 180);
      await _tap(t, find.text('Chapitre 1'));
      expect(find.text('Barre'), findsNothing);
      await _tap(t, find.byTooltip('Fermer le lecteur'));
      await _tap(t, find.byTooltip('Retour au catalogue'));
      expect(find.text('Éclipse'), findsOneWidget);
      expect(adapter.queries, ['', 'clip']);
      expect(t.takeException(), isNull);
    },
  );

  testWidgets(
    'le mode du livre prime : manga de droite à gauche, commandes et bascule',
    (t) async {
      final adapter = _Adapter();
      await _pump(t, adapter);
      await _tap(t, find.text('Éclipse'));
      await _tap(t, find.text('Chapitre 1'));
      expect(find.text('1 / 3'), findsOneWidget);
      await t.drag(find.byType(PageView), const Offset(550, 0));
      await t.pumpAndSettle();
      expect(find.text('2 / 3'), findsOneWidget);
      await _tap(t, find.byTooltip('Page suivante'));
      expect(find.text('3 / 3'), findsOneWidget);
      await _tap(t, find.byTooltip('Page précédente'));
      await _tap(t, find.byTooltip('Mode webtoon'));
      expect(find.byType(PageView), findsNothing);
      await _tap(t, find.byTooltip('Mode manga'));
      expect(find.text('2 / 3'), findsOneWidget);
      expect(adapter.pageRequests, 1);
    },
  );

  testWidgets(
    'mode webtoon hérité : réessai, défilement continu et désactivation',
    (t) async {
      final adapter = _Adapter()..failPages = true;
      final container = await _pump(t, adapter);
      await _tap(t, find.text('Aurore'));
      await _tap(t, find.text('Chapitre 1'));
      expect(find.text('Chapitre inaccessible.'), findsOneWidget);
      adapter.failPages = false;
      await _tap(t, find.text('Réessayer'));
      expect(find.byType(PageView), findsNothing);
      final first = find.byWidgetPredicate(
        (w) => w is Image && w.semanticLabel == 'Page 1',
      );
      final top = t.getTopLeft(first).dy;
      await t.dragFrom(const Offset(400, 450), const Offset(0, -250));
      await t.pumpAndSettle();
      expect(t.getTopLeft(first).dy, lessThan(top));
      container.read(_installed.notifier).state = [];
      await t.pumpAndSettle();
      expect(first, findsNothing);
      expect(find.textContaining('indisponible'), findsOneWidget);
      expect(adapter.pageRequests, 2);
    },
  );
}
