import 'dart:convert';

import 'package:html/dom.dart';
import 'package:html/parser.dart' as html;

import 'models.dart';
import 'transport.dart';

class MadaraAdapter implements SourceAdapter {
  MadaraAdapter(this._transport);
  final SourceTransport _transport;

  Future<(Uri, Document)> _load(Uri url) async {
    final response = await _transport.get(url, sameOrigin: true);
    return (response.url, _document(response.bytes));
  }

  static Document _document(List<int> bytes) =>
      html.parse(utf8.decode(bytes, allowMalformed: true));

  static Uri? _resolve(String? raw, Uri base) {
    if (raw == null || raw.trim().startsWith('#')) return null;
    try {
      return sourceUri(raw, base);
    } on SourceException {
      return null;
    }
  }

  static Uri? _local(String? raw, Uri base) {
    final uri = _resolve(raw, base);
    return uri?.origin == base.origin ? uri : null;
  }

  static Uri _page(String id, ReadingSource source) {
    return _local(id, source.url) ??
        (throw const SourceException(
          'Le lien ne correspond pas au site Madara choisi.',
        ));
  }

  static Uri? _image(Element? image, Uri base) {
    if (image == null) return null;
    for (final attribute in [
      'data-src',
      'data-lazy-src',
      'data-original',
      'src',
    ]) {
      final url = _resolve(image.attributes[attribute], base);
      if (url != null) return url;
    }
    return null;
  }

  @override
  Future<List<Shelf>> catalog(ReadingSource source, {String query = ''}) async {
    final search = query.trim();
    final address = search.isEmpty
        ? source.url
        : source.url.replace(
            queryParameters: {'s': search, 'post_type': 'wp-manga'},
          );
    final (url, doc) = await _load(address);
    final cards = doc.querySelectorAll(
      '.page-item-detail, .c-tabs-item__content',
    );
    if (cards.isEmpty &&
        doc.querySelector(
              '.wp-manga-page, .wp-manga-chapter, '
              '.wp-manga, .c-page__content .manga, link[href*="/themes/madara/"]',
            ) ==
            null) {
      throw const SourceException(
        'Site incompatible : aucun catalogue Madara standard détecté.',
      );
    }
    final books = <String, Book>{};
    void addBook(Element link, Element? card) {
      final uri = _local(link.attributes['href'], url);
      final title = link.text.trim();
      if (uri == null || title.isEmpty) return;
      final cover =
          card?.querySelector('.item-thumb img, .tab-thumb img') ??
          card?.querySelector('img');
      final id = uri.toString();
      books[id] ??= Book(id: id, title: title, cover: _image(cover, url));
    }

    const selector = '.post-title a[href]';
    for (final card in cards) {
      final link = card.querySelector(selector);
      if (link != null) addBook(link, card);
    }
    if (cards.isEmpty) {
      for (final link in doc.querySelectorAll(selector)) {
        addBook(link, null);
      }
    }
    if (books.isEmpty) {
      if (search.isNotEmpty) return [];
      throw const SourceException(
        'Aucun titre exploitable dans ce catalogue Madara.',
      );
    }
    return [
      Shelf(
        title: search.isEmpty ? 'Catalogue' : 'Résultats',
        books: books.values.toList(),
      ),
    ];
  }

  @override
  Future<List<Chapter>> chapters(
    ReadingSource source,
    Book book, {
    bool Function()? isActive,
  }) async {
    final (url, doc) = await _load(_page(book.id, source));
    const selector = '.wp-manga-chapter a[href]';
    var links = doc.querySelectorAll(selector);
    if (links.isEmpty) {
      if (isActive?.call() == false) {
        throw const SourceException('Source désactivée.');
      }
      final directory = url.path.endsWith('/')
          ? url
          : url.replace(path: '${url.path}/');
      final ajax = directory.resolve('ajax/chapters/');
      links = _document(await _transport.post(ajax)).querySelectorAll(selector);
    }
    final chapters = <String, Chapter>{};
    for (final link in links) {
      final uri = _local(link.attributes['href'], url);
      final title = link.text.trim();
      if (uri == null || title.isEmpty) continue;
      final id = uri.toString();
      chapters[id] ??= Chapter(id: id, title: title);
    }
    if (chapters.isEmpty) {
      throw const SourceException(
        'Aucun chapitre Madara accessible sur ce site.',
      );
    }
    return chapters.values.toList();
  }

  @override
  Future<List<Uri>> pages(
    ReadingSource source,
    Book book,
    Chapter chapter,
  ) async {
    final (url, doc) = await _load(_page(chapter.id, source));
    final pages = [
      for (final image in doc.querySelectorAll('.reading-content img'))
        ?_image(image, url),
    ];
    if (pages.isEmpty) {
      throw const SourceException(
        'Aucune page lisible : ce lecteur Madara est vide ou nécessite un script.',
      );
    }
    return pages;
  }
}
