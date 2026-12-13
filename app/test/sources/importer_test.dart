import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/source_importer.dart';
import 'package:nyatoon/features/sources/transport.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protobuf/protobuf.dart';

final _base = Uri.parse('https://depot.example/bd/');

class _Transport extends Fake implements SourceTransport {
  _Transport(this.files);
  final Map<String, Object> files;
  final calls = <Uri>[];

  @override
  Future<SourceDocument> get(Uri url, {bool sameOrigin = false}) async {
    calls.add(url);
    final body = files[url.path];
    if (body == null) throw const SourceException('Fichier absent.');
    return (
      url: url,
      bytes: body is Uint8List ? body : utf8.encode(body as String),
    );
  }
}

const _native = {
  'nyanim': 1,
  'id': 'lune',
  'name': 'Lune',
  'kind': 'json',
  'language': 'fr',
  'mode': 'webtoon',
  'url': '../catalogue.json',
};

const _legacy = '''[{
  "apk":"ignore.apk", "sources":[
    {"id":"4505830566611664829","name":"MangaDex","lang":"fr","baseUrl":"https://mangadex.org"},
    {"id":4505830566611664829,"name":"Doublon","lang":"fr","baseUrl":"https://autre.example"},
    {"id":42,"name":"MangaDex","lang":"pt-BR","baseUrl":"https://mangadex.org.example"}
  ]
}]''';

const _list = '''{"extensions":[{"sources":[
  {"id":123,"name":"Étoile","language":"fr","homeUrl":"./site/"}
]}]}''';

// Message Source de MangaDex FR : id int64, nom, langue et site.
Uint8List _protoList() {
  final source = Uint8List.fromList([
    8,
    189,
    255,
    240,
    167,
    240,
    160,
    251,
    195,
    62,
    18,
    8,
    ...utf8.encode('MangaDex'),
    26,
    2,
    ...utf8.encode('fr'),
    34,
    20,
    ...utf8.encode('https://mangadex.org'),
  ]);
  final extension = CodedBufferWriter()
    ..writeField(1, PbFieldType.OS, 'Extension')
    ..writeField(7, PbFieldType.O3, 1)
    ..writeField(8, PbFieldType.OY, source)
    ..writeField(8, PbFieldType.OY, source);
  return (CodedBufferWriter()
        ..writeField(1, PbFieldType.OY, extension.toBuffer()))
      .toBuffer();
}

void main() {
  final invalid = throwsA(isA<SourceException>());
  final url = _base.resolve('index');
  Future<List<ReadingSource>> read(Object data) =>
      SourceImporter(_Transport({'/bd/index': data})).discover(url);

  test('manifeste Nyanim : URL relative, mode et activation locale', () async {
    final http = _Transport({
      '/bd/index': jsonEncode({..._native, 'enabled': false}),
    });
    final source = (await SourceImporter(http).discover(url)).single;
    expect(source.id, 'lune');
    expect(source.kind, SourceKind.json);
    expect(source.mode, ReadingMode.webtoon);
    expect(source.enabled, isTrue);
    expect(source.url, _base.resolve('../catalogue.json'));
    expect(http.calls, [url]);
  });

  test(
    'refuse version, adaptateur, route ou URL de manifeste invalide',
    () async {
      for (final change in [
        {'nyanim': 2},
        {'kind': 'script'},
        {'id': '../home'},
        {'url': 42},
        {'url': 'file:///local'},
        {'kind': 'mangadex'},
      ]) {
        await expectLater(read(jsonEncode({..._native, ...change})), invalid);
      }
    },
  );

  test('index historique sans repo : conserve les langues et le premier ID, sans sonder les sites', () async {
    final http = _Transport({'/bd/index.min.json': _legacy});
    final sources = await SourceImporter(http)
        .discover(_base.resolve('index.min.json'));
    expect(sources.map((s) => s.id), ['mihon-4505830566611664829', 'mihon-42']);
    expect(sources.first.kind, SourceKind.mangadex);
    expect(sources.first.name, 'MangaDex');
    expect(sources.last.language, 'pt-BR');
    expect(sources.last.kind, SourceKind.madara);
    expect(http.calls, [
      _base.resolve('repo.json'),
      _base.resolve('index.min.json'),
    ]);
  });

  test(
    'repo historique sans index_v2 : charge son index une seule fois',
    () async {
      final http = _Transport({
        '/bd/repo.json': '{"meta":{"name":"Ancien"}}',
        '/bd/index.min.json': _legacy,
      });
      expect(
        await SourceImporter(http).discover(_base.resolve('repo.json')),
        hasLength(2),
      );
      expect(http.calls, [
        _base.resolve('repo.json'),
        _base.resolve('index.min.json'),
      ]);
    },
  );

  test('index migré → repo → index_v2 → liste JSON relative', () async {
    final http = _Transport({
      '/bd/index.min.json': _legacy,
      '/bd/repo.json': '{"index_v2":"v2/index.json"}',
      '/bd/v2/index.json':
          '{"extensionList":null,"extensionListUrl":"../listes/fr"}',
      '/bd/listes/fr': _list,
    });
    final result = await SourceImporter(http)
        .discover(_base.resolve('index.min.json'));
    expect(result.single.id, 'mihon-123');
    expect(result.single.name, 'Étoile');
    expect(result.single.url, _base.resolve('listes/site/'));
    expect(http.calls, [
      _base.resolve('repo.json'),
      _base.resolve('v2/index.json'),
      _base.resolve('listes/fr'),
    ]);
  });

  test('ancien index supprimé : retrouve le dépôt via repo.json', () async {
    final http = _Transport({
      '/bd/repo.json': '{"index_v2":"index.json"}',
      '/bd/index.json': _list,
    });
    final result = await SourceImporter(http)
        .discover(_base.resolve('index.min.json'));
    expect(result.single.id, 'mihon-123');
  });

  test('ne propose pas les avis de migration comme sources', () async {
    final http = _Transport({
      '/bd/index.min.json': '''[{"sources":[
        {"id":"1","name":"Outdated App","lang":"all","baseUrl":"https://site.example"},
        {"id":"1","name":"Update to Mihon 0.20.1+","lang":"all","baseUrl":"https://mihon.app"}
      ]}]''',
    });
    await expectLater(
      SourceImporter(http).discover(_base.resolve('index.min.json')),
      invalid,
    );
  });

  test('dépôt JSON v2 intégré avec champs optionnels nuls', () async {
    final result = await read(
      ' \n {"extensionList":$_list,"extensionListUrl":null}',
    );
    expect(result.single.kind, SourceKind.madara);
    expect(result.single.url, _base.resolve('site/'));
  });

  test('ignore les entrées inexploitables sans perdre les suivantes', () async {
    final result = await read('''[null, {"sources":null}, {"sources":[
      false, {}, {"id":"abc","name":"Non","lang":"fr","baseUrl":"https://site.example"},
      {"id":1,"name":" ","lang":"fr","baseUrl":"https://site.example"},
      {"id":2,"name":"Non","lang":"fr","baseUrl":"http://site.example"},
      {"id":3,"name":"Non","lang":"fr","baseUrl":""},
      {"id":4,"name":"Non","lang":12,"baseUrl":"https://site.example"},
      {"id":5,"name":"Non","lang":"fr","baseUrl":"javascript:bad"},
      {"id":7,"name":"Non","lang":"fr","baseUrl":"unsupported"},
      {"id":8,"name":"Non","lang":"fr","baseUrl":"not a url"},
      {"id":9,"name":"Non","lang":"fr","baseUrl":"plugin.apk"},
      {"id":"+10","name":"Non","lang":"fr","baseUrl":"https://site.example"},
      {"id":6,"name":"Oui","lang":"fr","baseUrl":"https://site.example"}
    ]}]''');
    expect(result.single.id, 'mihon-6');
  });

  test('Protobuf intégré : int64 exact et champs inconnus ignorés', () async {
    final store = CodedBufferWriter()
      ..writeField(1, PbFieldType.OS, 'Dépôt')
      ..writeField(101, PbFieldType.OY, _protoList());
    final source = (await read(store.toBuffer())).single;
    expect(source.id, 'mihon-4505830566611664829');
    expect(source.kind, SourceKind.mangadex);
    expect(source.language, 'fr');
    expect(source.name, 'MangaDex');
  });

  test(
    'Protobuf avec extensionListUrl vers une ExtensionList binaire',
    () async {
      final store = CodedBufferWriter()
        ..writeField(102, PbFieldType.OS, 'list.pb');
      final http = _Transport({
        '/bd/index': store.toBuffer(),
        '/bd/list.pb': _protoList(),
      });
      final result = await SourceImporter(http).discover(url);
      expect(result.single.url, Uri.parse('https://mangadex.org'));
      expect(http.calls, [url, _base.resolve('list.pb')]);
    },
  );

  test(
    'refuse liens non HTTPS, exécutables et cycles avant le téléchargement',
    () async {
      for (final link in [
        'http://site.example',
        'index#boucle',
        'plugin.apk',
        'file:///ici',
      ]) {
        final http = _Transport({
          '/bd/index': jsonEncode({'index_v2': link}),
        });
        await expectLater(SourceImporter(http).discover(url), invalid);
        expect(http.calls, [url]);
      }
      final http = _Transport({});
      await expectLater(
        SourceImporter(http).discover(Uri.parse('http://site.example')),
        invalid,
      );
      expect(http.calls, isEmpty);
    },
  );

  test('erreur de source pour dépôt vide, incompatible ou tronqué', () async {
    for (final data in [
      '',
      '{}',
      '[]',
      '{',
      '<html>',
      '{"extensionListUrl":123}',
      '[{"name":"Extension seule","apk":"plugin.apk"}]',
      Uint8List.fromList([0xaa, 6, 10, 1]),
    ]) {
      await expectLater(read(data), invalid);
    }
  });

  const reference = String.fromEnvironment('MIHON_INDEX');
  if (reference.isNotEmpty) {
    test('index réel fourni localement : MangaDex FR', () async {
      final raw = await File(reference).readAsBytes();
      final bytes = raw[0] == 0x1f && raw[1] == 0x8b
          ? Uint8List.fromList(gzip.decode(raw))
          : raw;
      final sources = await read(bytes);
      final fr = sources.singleWhere(
        (s) => s.id == 'mihon-4505830566611664829',
      );
      expect(fr.language, 'fr');
      expect(fr.kind, SourceKind.mangadex);
      expect(sources.map((s) => s.id).toSet(), hasLength(sources.length));
      expect(sources.length, greaterThan(1000));
    });
  }
}
