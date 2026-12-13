import 'dart:io';
import 'dart:convert';

import 'package:nyatoon/features/sources/models.dart';
import 'package:nyatoon/features/sources/source_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Client extends Mock implements HttpClient {}

class _Request extends Mock implements HttpClientRequest {}

class _Response extends Mock implements HttpClientResponse {}

class _Headers extends Mock implements HttpHeaders {}

void main() {
  test(
    'un manifeste redirigé résout le catalogue depuis son adresse finale',
    () async {
      final link = Uri.parse('https://bd.example/latest');
      final client = _Client();
      final headers = _Headers();
      when(() => headers.value(HttpHeaders.locationHeader))
          .thenReturn('/v1/source.json');
      for (final url in [link, link.resolve('/v1/source.json')]) {
        final request = _Request();
        final response = _Response();
        when(() => client.openUrl('GET', url)).thenAnswer((_) async => request);
        when(() => request.close()).thenAnswer((_) async => response);
        when(() => response.isRedirect).thenReturn(url == link);
        when(() => response.headers).thenReturn(headers);
        when(() => response.statusCode).thenReturn(200);
        when(
          () => response.listen(
            any(),
            onError: any(named: 'onError'),
            onDone: any(named: 'onDone'),
            cancelOnError: any(named: 'cancelOnError'),
          ),
        ).thenAnswer(
          (i) =>
              Stream<List<int>>.value(
                utf8.encode(
                  '{"nyanim":1,"id":"bd","name":"BD","language":"fr","kind":"json","url":"catalogue.json"}',
                ),
              ).listen(
                i.positionalArguments.first,
                onError: i.namedArguments[#onError],
                onDone: i.namedArguments[#onDone],
                cancelOnError: i.namedArguments[#cancelOnError],
              ),
        );
      }
      final scope = ProviderContainer();
      addTearDown(scope.dispose);
      await HttpOverrides.runZoned(() async {
        final result = await scope.read(importerProvider).discover(link);
        expect(result.single.url, link.resolve('/v1/catalogue.json'));
      }, createHttpClient: (_) => client);
    },
  );
  test(
    'une redirection de fiche Madara ne peut pas quitter son origine',
    () async {
      final source = ReadingSource(
        id: 'bd',
        name: 'BD',
        language: 'fr',
        kind: SourceKind.madara,
        url: Uri.parse('https://bd.example/'),
      );
      final book = Book(
        id: source.url.resolve('livre').toString(),
        title: 'Livre',
      );
      final client = _Client();
      final request = _Request();
      final response = _Response();
      final headers = _Headers();
      when(() => client.openUrl('GET', Uri.parse(book.id)))
          .thenAnswer((_) async => request);
      when(() => request.close()).thenAnswer((_) async => response);
      when(() => response.isRedirect).thenReturn(true);
      when(() => response.listen(null))
          .thenAnswer((_) => const Stream<List<int>>.empty().listen(null));
      when(() => client.openUrl('GET', Uri.parse('https://autre.example/')))
          .thenThrow(StateError('Accès à un autre site'));
      when(() => response.headers).thenReturn(headers);
      when(() => headers.value(HttpHeaders.locationHeader))
          .thenReturn('https://autre.example/');
      final scope = ProviderContainer();
      addTearDown(scope.dispose);
      await HttpOverrides.runZoned(() async {
        await expectLater(
          scope.read(adapterProvider(source.kind)).chapters(source, book),
          throwsA(isA<SourceException>()),
        );
      }, createHttpClient: (_) => client);
      verifyNever(
        () => client.openUrl('GET', Uri.parse('https://autre.example/')),
      );
    },
  );
}
