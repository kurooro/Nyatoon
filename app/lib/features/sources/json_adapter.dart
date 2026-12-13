import 'dart:convert';

import 'models.dart';
import 'transport.dart';

typedef _Volume = ({
  Map<String, Chapter> chapters,
  Map<String, List<Uri>> pages,
});

class JsonAdapter implements SourceAdapter {
  JsonAdapter(this._transport);
  final SourceTransport _transport;
  final _cache = <Uri, _Catalog>{};

  void invalidate(Uri url) => _cache.remove(url);

  Future<_Catalog> _read(Uri url) async {
    final previous = _cache[url];
    if (previous != null) return previous;
    final data = await _transport.get(url);
    try {
      final catalog = _Catalog.parse(
        jsonDecode(utf8.decode(data.bytes)),
        data.url,
      );
      if (_cache.length >= 3) _cache.remove(_cache.keys.first);
      return _cache[url] = catalog;
    } on FormatException {
      throw const SourceException(
        'Le catalogue ne contient pas de JSON lisible.',
      );
    }
  }

  @override
  Future<List<Shelf>> catalog(ReadingSource source, {String query = ''}) async {
    final shelves = (await _read(source.url)).shelves;
    final filter = query.toLowerCase().trim();
    if (filter.isEmpty) return shelves;
    return shelves
        .map(
          (s) => Shelf(
            title: s.title,
            books: s.books
                .where((b) => b.title.toLowerCase().contains(filter))
                .toList(),
          ),
        )
        .where((s) => s.books.isNotEmpty)
        .toList();
  }

  @override
  Future<List<Chapter>> chapters(
    ReadingSource source,
    Book book, {
    bool Function()? isActive,
  }) async =>
      (await _read(source.url)).volumes[book.id]?.chapters.values.toList() ??
      const [];

  @override
  Future<List<Uri>> pages(
    ReadingSource source,
    Book book,
    Chapter chapter,
  ) async =>
      (await _read(source.url)).volumes[book.id]?.pages[chapter.id] ?? const [];
}

class _Catalog {
  _Catalog(this.shelves, this.volumes);
  final List<Shelf> shelves;
  final Map<String, _Volume> volumes;
  static const _error = SourceException(
    'Catalogue incomplet : vérifie les rubriques, les titres et les pages.',
  );

  static String _text(Object? value) {
    if (value is! String || value.trim().isEmpty) throw _error;
    return value.trim();
  }

  static Iterable<Map<String, dynamic>> _items(Object? value) sync* {
    if (value is! List || value.isEmpty) throw _error;
    for (final item in value) {
      if (item is! Map<String, dynamic>) throw _error;
      yield item;
    }
  }

  factory _Catalog.parse(Object? root, Uri url) {
    if (root is! Map<String, dynamic>) throw _error;
    final volumes = <String, _Volume>{};
    final shelves = <Shelf>[];
    for (final row in _items(root['shelves'])) {
      final books = <Book>[];
      for (final entry in _items(row['books'])) {
        final id = _text(entry['id']);
        if (volumes.containsKey(id)) {
          throw const SourceException('Identifiant de livre en double.');
        }
        final mode = entry['mode'];
        final book = Book(
          id: id,
          title: _text(entry['title']),
          description: entry['description'] is String
              ? entry['description'] as String
              : '',
          cover: entry['cover'] == null
              ? null
              : sourceUri(_text(entry['cover']), url),
          mode: switch (mode) {
            null => null,
            'manga' => ReadingMode.manga,
            'webtoon' => ReadingMode.webtoon,
            _ => throw _error,
          },
        );
        final chapters = <String, Chapter>{};
        final pages = <String, List<Uri>>{};
        for (final part in _items(entry['chapters'])) {
          final key = _text(part['id']);
          final images = part['pages'];
          if (chapters.containsKey(key) || images is! List || images.isEmpty) {
            throw _error;
          }
          chapters[key] = Chapter(id: key, title: _text(part['title']));
          pages[key] = [for (final raw in images) sourceUri(_text(raw), url)];
        }
        volumes[id] = (chapters: chapters, pages: pages);
        books.add(book);
      }
      shelves.add(Shelf(title: _text(row['title']), books: books));
    }
    return _Catalog(shelves, volumes);
  }
}
