import 'dart:convert';

import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:nyatoon/features/sources/json_adapter.dart';
import 'package:flutter_test/flutter_test.dart';

class _Transport extends Fake implements SourceTransport {
  int reads = 0;
  String document =
      '''{"shelves":[{"title":"À lire","books":[{"id":"lune","title":"La Lune","cover":"c.jpg","mode":"webtoon","chapters":[{"id":"1","title":"Départ","pages":["1.jpg","2.jpg"]}]}]}]}''';
  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    reads++;
    return (url: url, bytes: utf8.encode(document));
  }
}

void main() {
  final source = ReadingSource(
    id: 'atelier',
    name: 'Atelier',
    language: 'fr',
    url: Uri.parse('https://exemple.org/bd/index.json'),
    kind: SourceKind.json,
  );
  test(
    'descripteur réversible, sans identifiants réseau ni routes arbitraires',
    () {
      final json = source.withEnabled(false).toJson();
      final copy = ReadingSource.fromJson(json);
      expect(copy.enabled, isFalse);
      expect(copy.name, source.name);
      expect(copy.url, source.url);
      expect(
        () => ReadingSource.fromJson({...json, 'id': '../home'}),
        throwsA(isA<SourceException>()),
      );
      for (final raw in [
        'http://example.org',
        'https://moi:secret@exemple.org',
        'file:///etc/data',
        'https://127.0.0.1/',
        'https://[::1]/',
      ]) {
        expect(() => sourceUri(raw), throwsA(isA<SourceException>()));
      }
    },
  );
  test('catalogue natif, recherche, fiche et pages ordonnées depuis un seul téléchargement', () async {
    final http = _Transport();
    final adapter = JsonAdapter(http);
    final book = (await adapter.catalog(source)).single.books.single;
    expect(book.cover.toString(), 'https://exemple.org/bd/c.jpg');
    expect(book.mode, ReadingMode.webtoon);
    expect(
      (await adapter.catalog(source, query: 'LUNE')).single.books.single.title,
      'La Lune',
    );
    expect(await adapter.catalog(source, query: 'Soleil'), isEmpty);
    final chapter = (await adapter.chapters(source, book)).single;
    expect(chapter.title, 'Départ');
    expect(
      (await adapter.pages(source, book, chapter)).last.toString(),
      'https://exemple.org/bd/2.jpg',
    );
    expect(http.reads, 1);
  });
  test('refuse un catalogue avec une page locale avant installation', () async {
    final http = _Transport();
    http.document = http.document.replaceFirst('2.jpg', 'file:///tmp/x');
    await expectLater(
      JsonAdapter(http).catalog(source),
      throwsA(isA<SourceException>()),
    );
  });
}
