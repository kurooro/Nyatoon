import 'dart:convert';
import 'dart:typed_data';

import 'package:nyatoon/features/sources/madara_adapter.dart';
import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:flutter_test/flutter_test.dart';

class _Site implements SourceTransport {
  _Site(this.getHtml, {this.postHtml});

  final String Function(Uri) getHtml;
  final String Function(Uri)? postHtml;

  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async =>
      (url: url, bytes: utf8.encode(getHtml(url)));

  @override
  Future<Uint8List> post(Uri url) async =>
      utf8.encode(postHtml?.call(url) ?? fail('POST inattendu : $url'));
}

final _source = ReadingSource(
  id: 'site',
  name: 'Site',
  language: 'fr',
  kind: SourceKind.madara,
  url: Uri.parse('https://site.test/'),
);
const _book = Book(id: 'https://site.test/manga/lune/', title: 'Lune');
const _chapter = Chapter(id: 'https://site.test/manga/lune/un/', title: 'Un');
const _card = '''
<div class="page-item-detail manga">
  <div class="item-thumb"><img src="placeholder.png" data-src="//cdn.test/lune.png"></div>
  <div class="post-title"><h3><a href="/manga/lune/"> Lune &amp; ciel </a></h3></div>
</div>''';
const _chapters = '''
<li class="wp-manga-chapter"><a href="deux/"> Deux </a></li>
<li class="wp-manga-chapter"><a href="//ailleurs.test/un/">Externe</a></li>
<li class="wp-manga-chapter"><a href="/manga/lune/un/">Un</a></li>''';

Matcher _error(String word) => throwsA(
  isA<SourceException>().having(
    (e) => e.message.toLowerCase(),
    'message',
    contains(word),
  ),
);

void main() {
  test(
    'pas de POST AJAX si la source est retirée pendant le chargement',
    () async {
      var active = true;
      final adapter = MadaraAdapter(
        _Site((_) {
          active = false;
          return '<div id="manga-chapters-holder"></div>';
        }),
      );
      await expectLater(
        adapter.chapters(_source, _book, isActive: () => active),
        _error('désactivée'),
      );
    },
  );
  test('extrait les fiches locales uniques et leurs couvertures CDN', () async {
    final adapter = MadaraAdapter(
      _Site((url) {
        expect(url, _source.url);
        return '''
        <script src="/script.js"></script>$_card$_card
        <div class="page-item-detail"><div class="post-title">
          <a href="https://site.test:8443/manga/ailleurs/">Autre origine</a>
        </div></div>''';
      }),
    );
    final book = (await adapter.catalog(_source)).single.books.single;
    expect(book.id, _book.id);
    expect(book.title, 'Lune & ciel');
    expect(book.cover.toString(), 'https://cdn.test/lune.png');
  });

  test(
    'recherche WordPress de mangas, y compris les résultats en liste',
    () async {
      final adapter = MadaraAdapter(
        _Site((url) {
          expect(url.origin, _source.url.origin);
          expect(url.queryParameters['s'], 'Lune & ciel');
          expect(url.queryParameters['post_type'], 'wp-manga');
          return '''<div class="c-tabs-item__content">
        <div class="tab-thumb"><img src="/lune.jpg"></div>
        <div class="post-title"><a href="manga/lune/">Lune</a></div></div>''';
        }),
      );
      final shelves = await adapter.catalog(_source, query: ' Lune & ciel ');
      expect(shelves.single.books.single.id, _book.id);
      expect(
        shelves.single.books.single.cover.toString(),
        'https://site.test/lune.jpg',
      );
    },
  );

  test('un titre de blog générique ne valide pas un site Madara', () async {
    final adapter = MadaraAdapter(
      _Site((_) => '<div class="post-title"><a href="/post/">Blog</a></div>'),
    );
    await expectLater(adapter.catalog(_source), _error('madara'));
  });

  test(
    'un marqueur isolé ne transforme pas un article voisin en manga',
    () async {
      final adapter = MadaraAdapter(
        _Site(
          (_) => '''
      <div class="page-item-detail"></div>
      <div class="post-title"><a href="/post/">Blog</a></div>''',
        ),
      );
      await expectLater(adapter.catalog(_source), _error('madara'));
    },
  );

  test(
    'distingue recherche sans résultat et installation sans titre',
    () async {
      final adapter = MadaraAdapter(
        _Site((_) => '<body class="wp-manga-page"></body>'),
      );
      expect(await adapter.catalog(_source, query: 'rare'), isEmpty);
      await expectLater(adapter.catalog(_source), _error('titre'));
    },
  );

  test('les chapitres intégrés restent sur l’origine, sans POST', () async {
    final adapter = MadaraAdapter(
      _Site((url) {
        expect(url.toString(), _book.id);
        return _chapters;
      }),
    );
    final chapters = await adapter.chapters(_source, _book);
    expect(chapters.map((c) => c.title), ['Deux', 'Un']);
    expect(chapters.first.id, '${_book.id}deux/');
    expect(chapters.last.id, _chapter.id);
  });

  test('le conteneur vide déclenche le POST sur la fiche sans query', () async {
    final adapter = MadaraAdapter(
      _Site(
        (_) => '<div id="manga-chapters-holder" data-id="123"></div>',
        postHtml: (url) {
          expect(url.toString(), '${_book.id}ajax/chapters/');
          return _chapters;
        },
      ),
    );
    const book = Book(
      id: 'https://site.test/manga/lune?style=list',
      title: 'Lune',
    );
    expect((await adapter.chapters(_source, book)).last.title, 'Un');
  });

  test('un fragment AJAX vide donne une explication', () async {
    final adapter = MadaraAdapter(
      _Site(
        (_) => '<div id="manga-chapters-holder"></div>',
        postHtml: (_) => '',
      ),
    );
    await expectLater(adapter.chapters(_source, _book), _error('chapitre'));
  });

  test(
    'le POST conserve les segments encodés et l’origine de la fiche',
    () async {
      const book = Book(
        id: 'https://site.test/manga/%2F%2Failleurs.test',
        title: 'Lune',
      );
      final adapter = MadaraAdapter(
        _Site(
          (_) => '<div id="manga-chapters-holder"></div>',
          postHtml: (url) {
            expect(url.toString(), '${book.id}/ajax/chapters/');
            return _chapters;
          },
        ),
      );
      await adapter.chapters(_source, book);
    },
  );

  test('rejette une fiche ou un chapitre externe avant tout accès', () async {
    final adapter = MadaraAdapter(_Site((url) => fail('GET inattendu : $url')));
    const book = Book(id: 'https://autre.test/', title: 'Autre');
    const chapter = Chapter(id: 'https://site.test:444/un/', title: 'Un');
    await expectLater(
      adapter.chapters(_source, book),
      throwsA(isA<SourceException>()),
    );
    await expectLater(
      adapter.pages(_source, _book, chapter),
      throwsA(isA<SourceException>()),
    );
  });

  test(
    'lit les images HTTPS dans l’ordre HTML sans suivre les scripts',
    () async {
      final adapter = MadaraAdapter(
        _Site((url) {
          expect(url.toString(), _chapter.id);
          return '''<img src="/logo.png"><div class="reading-content">
        <img src="placeholder.jpg" data-lazy-src=" https://cdn.test/z.jpg ">
        <script src="/script.js"></script><img src="http://cdn.test/interdit.jpg">
        <img data-src="../../a.jpg" src="data:image/png;base64,abc">
        <img src="/fin.png"></div>''';
        }),
      );
      final pages = await adapter.pages(_source, _book, _chapter);
      expect(pages.map((p) => p.toString()), [
        'https://cdn.test/z.jpg',
        'https://site.test/manga/a.jpg',
        'https://site.test/fin.png',
      ]);
    },
  );

  test(
    'un lecteur uniquement JavaScript explique l’absence de pages',
    () async {
      final adapter = MadaraAdapter(
        _Site(
          (_) => '<div class="reading-content"><script src="/lecteur.js"></script></div>',
        ),
      );
      await expectLater(
        adapter.pages(_source, _book, _chapter),
        _error('page'),
      );
    },
  );
}
