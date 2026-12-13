enum SourceKind { json, mangadex, madara }

enum ReadingMode { manga, webtoon }

class SourceException implements Exception {
  const SourceException(this.message);
  final String message;
  @override
  String toString() => message;
}

Uri sourceUri(String raw, [Uri? base]) {
  const error = SourceException(
    'Adresse HTTPS publique attendue, sans identifiants.',
  );
  final value = raw.trim();
  if (value.isEmpty || value.length > 4096) throw error;
  try {
    final uri = base?.resolve(value) ?? Uri.parse(value);
    final host = uri.host;
    if (uri.scheme != 'https' ||
        uri.userInfo.isNotEmpty ||
        !host.contains('.') ||
        host.endsWith('.local') ||
        host.endsWith('.localhost') ||
        !RegExp(r'^[a-z0-9.-]+\.[a-z][a-z0-9-]+$').hasMatch(host) ||
        uri.port < 1 ||
        uri.port > 65535) {
      throw error;
    }
    return uri.removeFragment();
  } on FormatException {
    throw error;
  }
}

class ReadingSource {
  const ReadingSource({
    required this.id,
    required this.name,
    required this.language,
    required this.url,
    required this.kind,
    this.mode = ReadingMode.manga,
    this.enabled = true,
  });

  final String id, name, language;
  final Uri url;
  final SourceKind kind;
  final ReadingMode mode;
  final bool enabled;

  ReadingSource withEnabled(bool value) => ReadingSource(
    id: id,
    name: name,
    language: language,
    url: url,
    kind: kind,
    mode: mode,
    enabled: value,
  );

  Map<String, dynamic> toJson() => {
    'nyanim': 1,
    'id': id,
    'name': name,
    'language': language,
    'url': url.toString(),
    'kind': kind.name,
    'mode': mode.name,
    'enabled': enabled,
  };

  factory ReadingSource.fromJson(Map<String, dynamic> json) {
    const error = SourceException(
      'Descripteur de source Nyanim invalide ou incompatible.',
    );
    final id = json['id'],
        name = json['name'],
        lang = json['language'],
        raw = json['url'];
    final kind = SourceKind.values
        .where((k) => k.name == json['kind'])
        .firstOrNull;
    final mode = ReadingMode.values
        .where((m) => m.name == (json['mode'] ?? 'manga'))
        .firstOrNull;
    if (json['nyanim'] != 1 ||
        id is! String ||
        !RegExp(r'^[a-zA-Z0-9_-][a-zA-Z0-9_.-]{0,95}$').hasMatch(id) ||
        name is! String ||
        name.trim().isEmpty ||
        name.length > 80 ||
        RegExp(r'[\x00-\x1f\u202a-\u202e]').hasMatch(name) ||
        lang is! String ||
        !RegExp(r'^[a-zA-Z0-9-]{2,20}$').hasMatch(lang) ||
        raw is! String ||
        kind == null ||
        mode == null) {
      throw error;
    }
    final url = sourceUri(raw);
    if (kind == SourceKind.mangadex &&
        !{'mangadex.org', 'www.mangadex.org'}.contains(url.host)) {
      throw error;
    }
    return ReadingSource(
      id: id,
      name: name.trim(),
      language: lang,
      url: url,
      kind: kind,
      mode: mode,
      enabled: json['enabled'] != false,
    );
  }
}

class Book {
  const Book({
    required this.id,
    required this.title,
    this.cover,
    this.description = '',
    this.mode,
  });
  final String id, title, description;
  final Uri? cover;
  final ReadingMode? mode;
}

class Chapter {
  const Chapter({required this.id, required this.title});
  final String id, title;
}

class Shelf {
  const Shelf({required this.title, required this.books});
  final String title;
  final List<Book> books;
}

abstract interface class SourceAdapter {
  Future<List<Shelf>> catalog(ReadingSource source, {String query = ''});
  Future<List<Chapter>> chapters(
    ReadingSource source,
    Book book, {
    bool Function()? isActive,
  });
  Future<List<Uri>> pages(ReadingSource source, Book book, Chapter chapter);
}
