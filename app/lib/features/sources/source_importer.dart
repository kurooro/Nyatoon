import 'dart:convert';
import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import 'models.dart';
import 'transport.dart';

const _invalid = SourceException(
  'Dépôt Mihon ou manifeste Nyanim illisible ou incompatible.',
);

class SourceImporter {
  const SourceImporter(this._transport);
  final SourceTransport _transport;
  static final _executable = RegExp(
    r'\.(apk|jar|dex|js)$',
    caseSensitive: false,
  );
  static final _numericId = RegExp(r'^[0-9]{1,19}$');
  static final _notice = RegExp(
    r'^(outdated app$|update to mihon\b|unsupported$)',
    caseSensitive: false,
  );

  Future<List<ReadingSource>> discover(Uri url) async {
    var current = _address(url.toString());
    final visited = <Uri>{};
    // L’ancien index peut avoir disparu ou ne contenir que des avis de
    // migration. Le fichier voisin est facultatif sur les anciens dépôts.
    if (current.path.endsWith('/index.min.json')) {
      final repo = current.resolve('repo.json');
      visited.add(repo);
      final link = await _migration(repo);
      if (link != null) current = link;
    }
    while (visited.length < 4 && visited.add(current)) {
      final response = await _transport.get(current);
      current = response.url;
      final document = _decode(response.bytes);
      if (document is List) return _sources(document, current);
      if (document is! Map<String, dynamic>) throw _invalid;
      if (document.containsKey('nyanim')) {
        final raw = document['url'];
        if (raw is! String) throw _invalid;
        return [
          ReadingSource.fromJson({
            ...document,
            'url': _address(raw, current).toString(),
            'enabled': true,
          }),
        ];
      }
      final link = document['index_v2'] ?? document['extensionListUrl'];
      if (link is String) {
        current = _address(link, current);
        continue;
      }
      if (link != null) throw _invalid;
      final list = document['extensionList'] ?? document;
      if (list case {'extensions': List extensions}) {
        return _sources(extensions, current);
      }
      if (document['meta'] is Map && current.path.endsWith('/repo.json')) {
        current = current.resolve('index.min.json');
        continue;
      }
      throw _invalid;
    }
    throw const SourceException(
      'Le dépôt contient trop de liens ou une boucle.',
    );
  }

  Future<Uri?> _migration(Uri repo) async {
    final SourceDocument response;
    final Object? document;
    try {
      response = await _transport.get(repo);
      document = _decode(response.bytes);
    } on SourceException {
      // L’index historique reste exploitable sans métadonnées.
      return null;
    }
    if (document case {'index_v2': String link}) {
      return _address(link, response.url);
    }
    return null;
  }

  Object? _decode(Uint8List bytes) {
    try {
      final first = bytes.firstWhere((b) => b > 32, orElse: () => 0);
      if (first == 0x7b || first == 0x5b || first == 0xef) {
        try {
          return jsonDecode(utf8.decode(bytes));
        } on FormatException {
          // Un champ Protobuf n° 1 débute par 0x0a (LF) suivi de sa taille,
          // qui peut elle-même être le code ASCII de « [ » ou « { ».
          if (bytes.first != 0x0a) rethrow;
        }
      }
      return _protobuf(bytes);
    } on FormatException {
      throw _invalid;
    } on InvalidProtocolBufferException {
      throw _invalid;
    } on ArgumentError {
      throw _invalid;
    }
  }

  static Uri _address(String raw, [Uri? base]) {
    final uri = sourceUri(raw, base);
    if (_executable.hasMatch(uri.path)) throw _invalid;
    return uri;
  }

  static List<ReadingSource> _sources(List extensions, Uri base) {
    final found = <String, ReadingSource>{};
    for (final extension in extensions) {
      if (extension case {'sources': List entries}) {
        for (final entry in entries.whereType<Map>()) {
          final raw = entry['homeUrl'] ?? entry['baseUrl'];
          final name = entry['name'];
          final key = entry['id'];
          final id = key is int
              ? key
              : key is String && _numericId.hasMatch(key)
              ? int.tryParse(key)
              : null;
          if (id == null ||
              id <= 0 ||
              name is! String ||
              _notice.hasMatch(name.trim()) ||
              raw is! String ||
              raw.trim().toLowerCase() == 'unsupported' ||
              raw.trim().contains(' ')) {
            continue;
          }
          try {
            final url = _address(raw, base);
            // Hors MangaDex, seule l’installation peut confirmer Madara en
            // examinant le site choisi. Aucun site n’est sondé à l’import.
            final dex = const {
              'mangadex.org',
              'www.mangadex.org',
            }.contains(url.host);
            final source = ReadingSource.fromJson({
              'nyanim': 1,
              'id': 'mihon-$id',
              'name': name,
              'language': entry['language'] ?? entry['lang'],
              'url': url.toString(),
              'kind': dex ? 'mangadex' : 'madara',
            });
            found.putIfAbsent(source.id, () => source);
          } on SourceException {
            // Une source incomplète ne doit pas masquer les autres.
          }
        }
      }
    }
    if (found.isEmpty) {
      throw const SourceException(
        'Aucune source HTTPS exploitable dans ce dépôt.',
      );
    }
    return found.values.toList();
  }
}

// NetworkExtensionStore de Mihon : on ne décode que les métadonnées de
// lecture et on les présente sous la même forme que dans le JSON v2.
Map<String, dynamic> _protobuf(Uint8List bytes) {
  final store = _message(bytes);
  final link = store.text(102);
  if (link != null) return {'extensionListUrl': link};
  final list = store.messages(101).firstOrNull ?? store;
  return {
    'extensions': [
      for (final extension in list.messages(1))
        {
          'sources': [
            for (final source in extension.messages(8))
              {
                'id': source.getField(1)?.varints.firstOrNull?.toString(),
                'name': source.text(2),
                'language': source.text(3),
                'homeUrl': source.text(4),
              },
          ],
        },
    ],
  };
}

UnknownFieldSet _message(List<int> data) {
  final reader = CodedBufferReader(data);
  final fields = UnknownFieldSet()..mergeFromCodedBufferReader(reader);
  reader.checkLastTagWas(0);
  return fields;
}

extension on UnknownFieldSet {
  Iterable<UnknownFieldSet> messages(int number) =>
      getField(number)?.lengthDelimited.map(_message) ?? const [];

  String? text(int number) {
    final data = getField(number)?.lengthDelimited.firstOrNull;
    return data == null ? null : utf8.decode(data);
  }
}
