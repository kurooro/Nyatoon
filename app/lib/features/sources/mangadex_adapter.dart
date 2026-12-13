import 'dart:convert';

import 'models.dart';
import 'transport.dart';

class MangaDexAdapter implements SourceAdapter {
  MangaDexAdapter(this._transport);
  final SourceTransport _transport;
  static const _invalid = SourceException(
    'Réponse de MangaDex illisible ou incomplète.',
  );

  Future<Map<String, dynamic>> _get(
    List<String> path, [
    Map<String, String>? query,
  ]) async {
    final url = Uri(
      scheme: 'https',
      host: 'api.mangadex.org',
      pathSegments: path,
      queryParameters: query,
    );
    final bytes = (await _transport.get(url)).bytes;
    try {
      final json = jsonDecode(utf8.decode(bytes));
      if (json is! Map<String, dynamic> || json['result'] == 'error') {
        throw _invalid;
      }
      return json;
    } on FormatException {
      throw _invalid;
    }
  }

  static String _text(Object? value) => value is String ? value.trim() : '';

  static String _localized(Object? field, String language) {
    if (field is! Map) return '';
    for (final value in [field[language], field['en'], ...field.values]) {
      final text = _text(value);
      if (text.isNotEmpty) return text;
    }
    return '';
  }

  static Uri? _cover(String id, Object? relationships) {
    if (relationships is! List) return null;
    for (final relation in relationships) {
      if (relation case {
        'type': 'cover_art',
        'attributes': {'fileName': String file},
      }) {
        return Uri(
          scheme: 'https',
          host: 'uploads.mangadex.org',
          pathSegments: ['covers', id, '$file.256.jpg'],
        );
      }
    }
    return null;
  }

  Future<Shelf> _shelf(
    String title,
    String language,
    Map<String, String> params, {
    bool probe = false,
  }) async {
    final response = await _get(
      ['manga'],
      {
        'limit': probe ? '1' : '32',
        if (!probe) 'includes[]': 'cover_art',
        if (language != 'all') 'availableTranslatedLanguage[]': language,
        ...params,
      },
    );
    final data = response['data'];
    if (data is! List) throw _invalid;
    final books = <Book>[];
    for (final item in data) {
      if (item case {'id': String id, 'attributes': Map attributes}) {
        final name = _localized(attributes['title'], language);
        if (id.isEmpty || name.isEmpty) continue;
        books.add(
          Book(
            id: id,
            title: name,
            description: _localized(attributes['description'], language),
            cover: _cover(id, item['relationships']),
          ),
        );
      }
    }
    if (data.isNotEmpty && books.isEmpty) throw _invalid;
    return Shelf(title: title, books: books);
  }

  // L’installation n’a besoin que d’un titre lisible, sans tri ni couverture.
  Future<Shelf> probe(ReadingSource source) async {
    Future<Shelf> check() => _shelf(
      'Catalogue',
      source.language.toLowerCase(),
      const {},
      probe: true,
    );
    try {
      return await check();
    } on SourceTimeout {
      try {
        return await check();
      } on SourceTimeout {
        throw const SourceException(
          'MangaDex ne répond pas après deux essais. Ouvre https://api.mangadex.org/ping dans Safari : la réponse attendue est « pong ».',
        );
      }
    }
  }

  @override
  Future<List<Shelf>> catalog(ReadingSource source, {String query = ''}) async {
    final language = source.language.toLowerCase();
    final search = query.trim();
    if (search.isNotEmpty) {
      final shelf = await _shelf('Résultats', language, {'title': search});
      return shelf.books.isEmpty ? [] : [shelf];
    }
    SourceException? failure;
    Future<Shelf?> load(String title, String order) async {
      try {
        return await _shelf(title, language, {'order[$order]': 'desc'});
      } on SourceException catch (error) {
        failure ??= error;
        return null;
      }
    }

    final shelves = await Future.wait([
      load('Populaires', 'followedCount'),
      load('Nouveautés', 'latestUploadedChapter'),
    ]);
    final catalog = shelves
        .whereType<Shelf>()
        .where((shelf) => shelf.books.isNotEmpty)
        .toList();
    if (catalog.isEmpty) {
      throw failure ??
          const SourceException(
            'MangaDex ne propose aucun titre dans cette langue.',
          );
    }
    return catalog;
  }

  @override
  Future<List<Chapter>> chapters(
    ReadingSource source,
    Book book, {
    bool Function()? isActive,
  }) async {
    final language = source.language.toLowerCase();
    final chapters = <Chapter>[];
    var offset = 0;
    // MangaDex limite la fenêtre de pagination à 10 000 résultats.
    while (offset < 10000) {
      if (isActive?.call() == false) {
        throw const SourceException('Source désactivée.');
      }
      final response = await _get(
        ['manga', book.id, 'feed'],
        {
          'offset': '$offset',
          'limit': '500',
          if (language != 'all') 'translatedLanguage[]': language,
          'order[volume]': 'desc',
          'order[chapter]': 'desc',
        },
      );
      final data = response['data'];
      if (data is! List) throw _invalid;
      if (data.isEmpty) break;
      for (final item in data) {
        if (item case {'id': String id, 'attributes': Map attributes}) {
          if (id.isEmpty || attributes['externalUrl'] != null) continue;
          final number = _text(attributes['chapter']);
          final title = _text(attributes['title']);
          final label = [
            if (number.isNotEmpty) 'Chapitre $number',
            if (title.isNotEmpty) title,
          ].join(' — ');
          chapters.add(
            Chapter(id: id, title: label.isEmpty ? 'Chapitre spécial' : label),
          );
        }
      }
      offset += data.length;
      final total = response['total'];
      if (total is! int || offset >= total) break;
    }
    if (chapters.isEmpty) {
      throw const SourceException(
        'Aucun chapitre lisible sur MangaDex dans cette langue.',
      );
    }
    return chapters;
  }

  @override
  Future<List<Uri>> pages(
    ReadingSource source,
    Book book,
    Chapter chapter,
  ) async {
    final response = await _get(['at-home', 'server', chapter.id]);
    if (response case {
      'baseUrl': String url,
      'chapter': {'hash': String hash, 'data': List files},
    }) {
      final base = sourceUri(url);
      if (hash.isEmpty) throw _invalid;
      if (files.isEmpty) {
        throw const SourceException(
          'MangaDex ne fournit aucune page pour ce chapitre.',
        );
      }
      return [
        for (final file in files)
          if (_text(file).isNotEmpty)
            base.replace(pathSegments: ['data', hash, _text(file)])
          else
            throw _invalid,
      ];
    }
    throw _invalid;
  }
}
