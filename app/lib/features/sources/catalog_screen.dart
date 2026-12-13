import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../shared/widgets/app_shell.dart';
import '../../shared/widgets/clay/clay_button.dart';
import '../../shared/widgets/clay/clay_field.dart';
import '../../shared/widgets/clay/clay_tappable.dart';
import '../../shared/widgets/nyanim_state.dart';
import '../../shared/widgets/spatial/ambient_backdrop.dart';
import '../home/widgets/home_rail.dart';
import 'models.dart';
import 'source_controller.dart';
import 'source_image.dart';

part 'reader_screen.dart';

final _catalog = FutureProvider.autoDispose
    .family<List<Shelf>, (ReadingSource, String)>((ref, request) async {
      final (source, query) = request;
      final shelves = await ref
          .watch(adapterProvider(source.kind))
          .catalog(source, query: query);
      return shelves.where((shelf) => shelf.books.isNotEmpty).toList();
    });

final _chapters = FutureProvider.autoDispose
    .family<List<Chapter>, (ReadingSource, Book)>((ref, request) {
      final (source, book) = request;
      var disposed = false;
      ref.onDispose(() => disposed = true);
      return ref
          .watch(adapterProvider(source.kind))
          .chapters(
            source,
            book,
            isActive: () =>
                !disposed && ref.read(activeSourcesProvider).contains(source),
          );
    });

class SourceCatalogScreen extends StatelessWidget {
  const SourceCatalogScreen({super.key, required this.sourceId});
  final String sourceId;

  @override
  Widget build(BuildContext context) => AmbientBackdrop(
    child: _ActiveSource(
      id: sourceId,
      builder: (source) => _Catalog(key: ValueKey(source.id), source: source),
    ),
  );
}

/// Chaque route vérifie la source avant de s'abonner aux données distantes.
/// Une fiche ouverte ne transmet pas ses identifiants à une source remplacée.
class _ActiveSource extends ConsumerWidget {
  const _ActiveSource({required this.id, required this.builder, this.origin});
  final String id;
  final ReadingSource? origin;
  final Widget Function(ReadingSource) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registry = ref.watch(sourcesProvider);
    if (registry.isLoading) return const _Loading();
    final source = ref
        .watch(activeSourcesProvider)
        .where((s) => s.id == id && s.enabled)
        .firstOrNull;
    if (!registry.hasError &&
        source != null &&
        (origin == null ||
            (origin!.url == source.url && origin!.kind == source.kind))) {
      return builder(source);
    }
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          Space.md,
          origin == null ? AppShell.topInset : Space.md,
          Space.md,
          Space.md,
        ),
        child: registry.hasError
            ? _Failure(
                error: registry.error,
                retry: () => ref.invalidate(sourcesProvider),
              )
            : Text(
                'Source indisponible. Vérifie son activation dans Paramètres → Sources.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(Space.lg),
      child: CircularProgressIndicator(semanticsLabel: 'Chargement…'),
    ),
  );
}

class _Failure extends StatelessWidget {
  const _Failure({required this.error, required this.retry});
  final Object? error;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) => NyanimState(
    compact: true,
    title: 'Chargement impossible',
    message: switch (error) {
      SourceException(:final message) => message,
      _ => 'Vérifie ta connexion et réessaie.',
    },
    action: 'Réessayer',
    onAction: retry,
  );
}

class _Catalog extends ConsumerStatefulWidget {
  const _Catalog({super.key, required this.source});
  final ReadingSource source;

  @override
  ConsumerState<_Catalog> createState() => _CatalogState();
}

class _CatalogState extends ConsumerState<_Catalog> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _submit(String value) {
    FocusScope.of(context).unfocus();
    setState(() => _query = value.trim());
  }

  @override
  Widget build(BuildContext context) {
    final request = _catalog((widget.source, _query));
    final compact = MediaQuery.sizeOf(context).width < 720;
    final gutter = compact ? Space.md : Space.gutter;
    final text = Theme.of(context).textTheme;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              gutter,
              AppShell.topInset,
              gutter,
              Space.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(widget.source.name, style: text.headlineMedium),
                ),
                const SizedBox(height: Space.md),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ClayTextField(
                    controller: _search,
                    hintText: 'Rechercher un titre',
                    textInputAction: TextInputAction.search,
                    onSubmitted: _submit,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_query.isNotEmpty)
                          ClayIconButton(
                            icon: Icons.close_rounded,
                            tooltip: 'Effacer la recherche',
                            variant: ClayVariant.ghost,
                            onPressed: () {
                              _search.clear();
                              _submit('');
                            },
                          ),
                        ClayIconButton(
                          icon: Icons.search_rounded,
                          tooltip: 'Rechercher',
                          onPressed: () => _submit(_search.text),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        ref
            .watch(request)
            .when(
              skipLoadingOnRefresh: false,
              loading: () => const SliverToBoxAdapter(child: _Loading()),
              error: (error, _) => SliverToBoxAdapter(
                child: _Failure(
                  error: error,
                  retry: () => ref.invalidate(request),
                ),
              ),
              data: (shelves) {
                if (shelves.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        _query.isEmpty
                            ? 'Aucun titre disponible.'
                            : 'Aucun résultat.',
                      ),
                    ),
                  );
                }
                return SliverList.builder(
                  itemCount: shelves.length,
                  itemBuilder: (context, index) =>
                      _ShelfRail(source: widget.source, shelf: shelves[index]),
                );
              },
            ),
      ],
    );
  }
}

class _ShelfRail extends StatelessWidget {
  const _ShelfRail({required this.source, required this.shelf});
  final ReadingSource source;
  final Shelf shelf;

  // Sur ordinateur, MediaRail place le titre dans une Row non contrainte.
  String _heading(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final scaler = MediaQuery.textScalerOf(context);
    if (width < 1000 || scaler.scale(16) > 16) return shelf.title;
    final painter = TextPainter(
      text: TextSpan(
        text: shelf.title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      textDirection: Directionality.of(context),
      textScaler: scaler,
      maxLines: 1,
    )..layout(maxWidth: width - 2 * Space.gutter - Space.xl);
    final title = painter.didExceedMaxLines
        ? '${shelf.title.substring(0, painter.getLineBoundary(const TextPosition(offset: 0)).end).trimRight()}…'
        : shelf.title;
    painter.dispose();
    return title;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width < 720 ? 136.0 : 176.0;
    final style = Theme.of(context).textTheme.titleSmall!;
    final titleHeight =
        MediaQuery.textScalerOf(context).scale(style.fontSize!) * style.height!;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xl),
      child: HomeRail(
        title: _heading(context),
        itemCount: shelf.books.length,
        itemWidth: width,
        itemHeight: width / MediaRatio.poster + Space.sm + 2 * titleHeight,
        itemBuilder: (context, i) {
          final book = shelf.books[i];
          return ClayTappable(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => _BookScreen(source: source, book: book),
              ),
            ),
            builder: (context, hovered, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Cover(book: book),
                const SizedBox(height: Space.xs),
                Flexible(
                  child: Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hovered
                        ? style.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : style,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Cover extends ConsumerWidget {
  const _Cover({required this.book});
  final Book book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = book.cover;
    final transport = ref.watch(sourceTransportProvider);
    final fallback = Center(
      child: Icon(Icons.menu_book_rounded, color: context.palette.textLow),
    );
    return ClipRRect(
      borderRadius: Radii.rMd,
      child: AspectRatio(
        aspectRatio: MediaRatio.poster,
        child: ColoredBox(
          color: context.palette.surfaceRaised,
          child: url == null
              ? fallback
              : LayoutBuilder(
                  builder: (context, constraints) => Image(
                    image: SourceImage(url, transport, constraints.maxWidth),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => fallback,
                  ),
                ),
        ),
      ),
    );
  }
}

class _BookScreen extends StatelessWidget {
  const _BookScreen({required this.source, required this.book});
  final ReadingSource source;
  final Book book;

  @override
  Widget build(BuildContext context) {
    final gutter = MediaQuery.sizeOf(context).width < 720
        ? Space.md
        : Space.gutter;
    return AmbientBackdrop(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(gutter, AppShell.topInset, gutter, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClayIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: 'Retour au catalogue',
                onPressed: () => Navigator.of(context).pop(),
              ),
              Expanded(
                child: _ActiveSource(
                  id: source.id,
                  origin: source,
                  builder: (active) => _BookDetails(source: active, book: book),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookDetails extends ConsumerWidget {
  const _BookDetails({required this.source, required this.book});
  final ReadingSource source;
  final Book book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final request = _chapters((source, book));
    final description = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(book.title, style: text.headlineMedium),
        ),
        if (book.description.isNotEmpty) ...[
          const SizedBox(height: Space.sm),
          Text(book.description, style: text.bodyMedium),
        ],
      ],
    );
    final cover = SizedBox(width: 144, child: _Cover(book: book));
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: Space.md),
              if (MediaQuery.sizeOf(context).width < 600) ...[
                cover,
                const SizedBox(height: Space.md),
                description,
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    cover,
                    const SizedBox(width: Space.lg),
                    Expanded(child: description),
                  ],
                ),
              const SizedBox(height: Space.lg),
              Text('Chapitres', style: text.headlineSmall),
              const SizedBox(height: Space.sm),
            ],
          ),
        ),
        ref
            .watch(request)
            .when(
              skipLoadingOnRefresh: false,
              loading: () => const SliverToBoxAdapter(child: _Loading()),
              error: (error, _) => SliverToBoxAdapter(
                child: _Failure(
                  error: error,
                  retry: () => ref.invalidate(request),
                ),
              ),
              data: (chapters) => chapters.isEmpty
                  ? const SliverToBoxAdapter(
                      child: Text('Aucun chapitre disponible.'),
                    )
                  : SliverList.builder(
                      itemCount: chapters.length,
                      itemBuilder: (context, i) {
                        final chapter = chapters[i];
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: ClayButton(
                            label: chapter.title,
                            icon: Icons.menu_book_rounded,
                            wrapLabel: true,
                            variant: ClayVariant.ghost,
                            onPressed: () =>
                                Navigator.of(context, rootNavigator: true).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => _ReaderScreen(
                                      source: source,
                                      book: book,
                                      chapter: chapter,
                                    ),
                                  ),
                                ),
                          ),
                        );
                      },
                    ),
            ),
        const SliverToBoxAdapter(child: SizedBox(height: Space.xl)),
      ],
    );
  }
}
