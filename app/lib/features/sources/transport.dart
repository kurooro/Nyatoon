import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'models.dart';

typedef SourceDocument = ({Uri url, Uint8List bytes});

class SourceTimeout extends SourceException {
  SourceTimeout(String host)
    : super('Le serveur $host met trop de temps à répondre.');
}

abstract interface class SourceTransport {
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false});
  Future<Uint8List> post(Uri url);
}

/// Aucune session ni aucun intercepteur du serveur Nyanim sur ces requêtes.
class HttpSourceTransport implements SourceTransport {
  static const _maxBytes = 8 * 1024 * 1024;

  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) =>
      _send(url, 'GET', sameOrigin: sameOrigin);
  @override
  Future<Uint8List> post(Uri url) async => (await _send(url, 'POST')).bytes;

  Future<SourceDocument> _send(
    Uri url,
    String method, {
    bool sameOrigin = false,
  }) async {
    final client = HttpClient()..userAgent = 'Nyanim/1.0 (source reader)';
    try {
      return await _request(
        client,
        sourceUri(url.toString()),
        method,
        sameOrigin,
      ).timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw SourceTimeout(url.host);
    } on IOException {
      throw const SourceException(
        'Connexion à la source impossible. Vérifie le lien ou le réseau.',
      );
    } on FormatException {
      throw const SourceException('Réponse de la source illisible.');
    } finally {
      client.close(force: true);
    }
  }

  Future<SourceDocument> _request(
    HttpClient client,
    Uri url,
    String method,
    bool sameOrigin,
  ) async {
    for (var hop = 0; hop <= 4; hop++) {
      final request = await client.openUrl(method, url);
      request.followRedirects = false;
      if (method == 'POST') {
        request.headers.set('X-Requested-With', 'XMLHttpRequest');
      }
      final response = await request.close();
      final location = response.headers.value(HttpHeaders.locationHeader);
      if (response.isRedirect && location != null && method == 'GET') {
        final next = sourceUri(location, url);
        if (sameOrigin && next.origin != url.origin) {
          throw const SourceException(
            'La redirection quitte le site de la source.',
          );
        }
        url = next;
        await response.listen(null).cancel();
        continue;
      }
      if (response.statusCode != 200) {
        throw SourceException(
          'La source répond avec le code ${response.statusCode}.',
        );
      }
      final data = await _bounded(response);
      // Plusieurs dépôts publient un fichier gzip sans Content-Encoding.
      if (data.length >= 2 && data[0] == 0x1f && data[1] == 0x8b) {
        final decoded = await _bounded(
          Stream<List<int>>.value(data).transform(gzip.decoder),
        );
        return (url: url, bytes: decoded);
      }
      return (url: url, bytes: data);
    }
    throw const SourceException('Trop de redirections sur cette source.');
  }

  Future<Uint8List> _bounded(Stream<List<int>> stream) async {
    final result = BytesBuilder(copy: false);
    await for (final bytes in stream) {
      if (result.length + bytes.length > _maxBytes) {
        throw const SourceException('Le document dépasse 8 Mo.');
      }
      result.add(bytes);
    }
    return result.takeBytes();
  }
}
