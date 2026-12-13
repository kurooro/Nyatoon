import 'dart:convert';
import 'dart:typed_data';

import 'package:nyatoon/features/sources/mangadex_adapter.dart';
import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:flutter_test/flutter_test.dart';

class _Api implements SourceTransport {
  _Api(this.response);

  final Object Function(Uri) response;

  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    expect(url.origin, 'https://api.mangadex.org');
    return (url: url, bytes: utf8.encode(jsonEncode(response(url))));
  }

  @override
  Future<Uint8List> post(Uri url) => fail('POST inattendu : $url');
}

final _source = ReadingSource(
  id: 'md',
  name: 'MangaDex',
  language: 'fr',
  kind: SourceKind.mangadex,
  url: Uri.parse('https://mangadex.org'),
);
const _book = Book(id: 'serie', title: 'La lune');
const _chapter = Chapter(id: 'un', title: 'Départ');

const _manga = {
  'id': 'serie',
  'attributes': {
    'title': {'en': 'Moon', 'fr': 'La lune'},
    'description': {'fr': 'Une aventure.'},
  },
  'relationships': [
    {'type': 'author'},
    {
      'type': 'cover_art',
      'attributes': {'fileName': 'image.jpg'},
    },
  ],
};

Matcher _error(String word) => throwsA(
  isA<SourceException>().having(
    (e) => e.message.toLowerCase(),
    'message',
    contains(word),
  ),
);

void main() {
  test('conserve les populaires si les nouveautés ne répondent pas', () async {
    final adapter = MangaDexAdapter(
      _Api((url) {
        if (url.queryParameters.containsKey('order[latestUploadedChapter]')) {
          throw const SourceException('Délai dépassé.');
        }
        return {
          'data': [_manga],
        };
      }),
    );
    final shelf = (await adapter.catalog(_source)).single;
    expect(shelf.title, 'Populaires');
    expect(shelf.books.single.title, 'La lune');
  });
  test('une panne des deux rangées conserve le diagnostic réseau', () async {
    final adapter = MangaDexAdapter(
      _Api((_) => throw const SourceException('Délai dépassé.')),
    );
    await expectLater(adapter.catalog(_source), _error('délai'));
  });
  test('une désactivation arrête la pagination du flux', () async {
    var active = true;
    final adapter = MangaDexAdapter(
      _Api((url) {
        expect(url.queryParameters['offset'], '0');
        active = false;
        return {
          'data': [
            {'id': 'premier', 'attributes': {}},
          ],
          'total': 2,
        };
      }),
    );
    await expectLater(
      adapter.chapters(_source, _book, isActive: () => active),
      _error('désactivée'),
    );
  });
  test(
    'populaires et nouveautés demandent la langue et les couvertures',
    () async {
      final sorts = <String>[];
      final adapter = MangaDexAdapter(
        _Api((url) {
          expect(url.path, '/manga');
          final params = url.queryParameters;
          expect(params['availableTranslatedLanguage[]'], 'fr');
          expect(params['includes[]'], 'cover_art');
          sorts.add(params.keys.singleWhere((key) => key.startsWith('order[')));
          expect(params[sorts.last], 'desc');
          return {
            'result': 'ok',
            'data': [_manga],
          };
        }),
      );
      final catalog = await adapter.catalog(_source);
      expect(
        sorts,
        unorderedEquals([
          'order[followedCount]',
          'order[latestUploadedChapter]',
        ]),
      );
      expect(catalog.map((s) => s.title), ['Populaires', 'Nouveautés']);
      final book = catalog.first.books.single;
      expect(book.id, 'serie');
      expect(book.title, 'La lune');
      expect(book.description, 'Une aventure.');
      expect(
        book.cover.toString(),
        startsWith('https://uploads.mangadex.org/covers/serie/image.jpg'),
      );
    },
  );

  test('la recherche conserve les caractères spéciaux et accepte un titre de repli', () async {
    final adapter = MangaDexAdapter(
      _Api((url) {
        expect(url.queryParameters['title'], 'Été & lune');
        expect(url.queryParameters['availableTranslatedLanguage[]'], 'fr');
        return {
          'data': [
            {
              'id': 'moon',
              'attributes': {
                'title': {'en': 'Moon'},
              },
            },
          ],
        };
      }),
    );
    final shelves = await adapter.catalog(_source, query: ' Été & lune ');
    expect(shelves.single.books.single.title, 'Moon');
    expect(shelves.single.books.single.cover, isNull);
  });

  test('recherche vide et catalogue vide ont des issues distinctes', () async {
    final adapter = MangaDexAdapter(_Api((_) => {'data': []}));
    expect(await adapter.catalog(_source, query: 'rare'), isEmpty);
    await expectLater(adapter.catalog(_source), _error('mangadex'));
  });

  test(
    'les erreurs de format ne deviennent pas des recherches sans résultat',
    () async {
      final adapter = MangaDexAdapter(_Api((_) => {'result': 'error'}));
      await expectLater(
        adapter.catalog(_source, query: 'lune'),
        _error('mangadex'),
      );
    },
  );

  test('le décalage avance aussi pour les chapitres externes exclus', () async {
    final offsets = <int>[];
    final adapter = MangaDexAdapter(
      _Api((url) {
        expect(url.path, '/manga/serie/feed');
        expect(url.queryParameters['translatedLanguage[]'], 'fr');
        expect(url.queryParameters['order[chapter]'], 'desc');
        final offset = int.parse(url.queryParameters['offset']!);
        offsets.add(offset);
        expect(offset, lessThan(3));
        return {
          'offset': offset,
          'limit': 2,
          'total': 3,
          'data': offset == 0
              ? [
                  {
                    'id': 'externe',
                    'attributes': {'externalUrl': 'https://ailleurs.test'},
                  },
                  {
                    'id': 'deux',
                    'attributes': {'chapter': '2', 'title': null},
                  },
                ]
              : [
                  {
                    'id': 'un',
                    'attributes': {
                      'chapter': '1',
                      'title': 'Départ',
                      'externalUrl': null,
                    },
                  },
                ],
        };
      }),
    );
    final chapters = await adapter.chapters(_source, _book);
    expect(offsets, [0, 2]);
    expect(chapters.map((c) => c.id), ['deux', 'un']);
    expect(chapters.first.title, contains('2'));
    expect(chapters.last.title, contains('Départ'));
  });

  test(
    'un flux vide même si total est positif se termine avec un message',
    () async {
      final adapter = MangaDexAdapter(_Api((_) => {'total': 3, 'data': []}));
      await expectLater(adapter.chapters(_source, _book), _error('chapitre'));
    },
  );

  test(
    'at-home restitue les images originales dans l’ordre du serveur',
    () async {
      final adapter = MangaDexAdapter(
        _Api((url) {
          expect(url.path, '/at-home/server/un');
          return {
            'baseUrl': 'https://images.test',
            'chapter': {
              'hash': 'abc',
              'data': ['z.png', 'a.jpg'],
            },
          };
        }),
      );
      final pages = await adapter.pages(_source, _book, _chapter);
      expect(pages.map((p) => p.toString()), [
        'https://images.test/data/abc/z.png',
        'https://images.test/data/abc/a.jpg',
      ]);
    },
  );

  test('at-home signale un chapitre sans pages', () async {
    final adapter = MangaDexAdapter(
      _Api(
        (_) => {
          'baseUrl': 'https://images.test',
          'chapter': {'hash': 'abc', 'data': []},
        },
      ),
    );
    await expectLater(adapter.pages(_source, _book, _chapter), _error('page'));
  });
}
