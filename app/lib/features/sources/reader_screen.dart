part of 'catalog_screen.dart';

final _pages = FutureProvider.autoDispose
    .family<List<Uri>, (ReadingSource, Book, Chapter)>((ref, request) async {
      final (source, book, chapter) = request;
      final pages = await ref
          .watch(adapterProvider(source.kind))
          .pages(source, book, chapter);
      if (pages.isEmpty) {
        throw const SourceException('Aucune page disponible pour ce chapitre.');
      }
      return [for (final url in pages) sourceUri(url.toString())];
    });

class _ReaderScreen extends StatefulWidget {
  const _ReaderScreen({
    required this.source,
    required this.book,
    required this.chapter,
  });
  final ReadingSource source;
  final Book book;
  final Chapter chapter;

  @override
  State<_ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<_ReaderScreen> {
  late ReadingMode _mode = widget.book.mode ?? widget.source.mode;
  final _webtoon = GlobalKey<_WebtoonState>();
  int _index = 0;

  bool get _manga => _mode == ReadingMode.manga;

  void _switchMode() => setState(() {
    if (!_manga) _index = _webtoon.currentState?.visiblePage() ?? _index;
    _mode = _manga ? ReadingMode.webtoon : ReadingMode.manga;
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.palette.voidBg,
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(Space.xs),
            child: Row(
              children: [
                ClayIconButton(
                  icon: Icons.arrow_back_rounded,
                  tooltip: 'Fermer le lecteur',
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    '${widget.book.title} · ${widget.chapter.title}',
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: Space.sm),
                ClayIconButton(
                  icon: _manga
                      ? Icons.view_agenda_outlined
                      : Icons.menu_book_rounded,
                  tooltip: _manga ? 'Mode webtoon' : 'Mode manga',
                  onPressed: _switchMode,
                ),
              ],
            ),
          ),
          Expanded(
            child: _ActiveSource(
              id: widget.source.id,
              origin: widget.source,
              builder: (source) => Consumer(
                builder: (context, ref, _) {
                  final request = _pages((source, widget.book, widget.chapter));
                  return ref
                      .watch(request)
                      .when(
                        skipLoadingOnRefresh: false,
                        loading: () => const _Loading(),
                        error: (error, _) => Center(
                          child: SingleChildScrollView(
                            child: _Failure(
                              error: error,
                              retry: () => ref.invalidate(request),
                            ),
                          ),
                        ),
                        data: (pages) {
                          final start = _index.clamp(0, pages.length - 1);
                          return _manga
                              ? _Manga(
                                  pages: pages,
                                  start: start,
                                  onChanged: (i) => _index = i,
                                )
                              : _Webtoon(
                                  key: _webtoon,
                                  pages: pages,
                                  start: start,
                                );
                        },
                      );
                },
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Manga extends StatefulWidget {
  const _Manga({
    required this.pages,
    required this.start,
    required this.onChanged,
  });
  final List<Uri> pages;
  final int start;
  final ValueChanged<int> onChanged;

  @override
  State<_Manga> createState() => _MangaState();
}

class _MangaState extends State<_Manga> {
  late int _index = widget.start;
  late final _controller = PageController(initialPage: _index, keepPage: false);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _turn(int delta) {
    final target = _index + delta;
    if (target < 0 || target >= widget.pages.length) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(target);
    } else {
      _controller.animateToPage(
        target,
        duration: Motion.fast,
        curve: Motion.standard,
      );
    }
  }

  @override
  Widget build(BuildContext context) => CallbackShortcuts(
    bindings: {
      const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _turn(1),
      const SingleActivator(LogicalKeyboardKey.arrowRight): () => _turn(-1),
    },
    child: Focus(
      autofocus: true,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              reverse: Directionality.of(context) == TextDirection.ltr,
              itemCount: widget.pages.length,
              onPageChanged: (i) {
                setState(() => _index = i);
                widget.onChanged(i);
              },
              itemBuilder: (_, i) => _PageImage(url: widget.pages[i], index: i),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Space.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              textDirection: TextDirection.ltr,
              children: [
                ClayIconButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Page suivante',
                  onPressed: _index + 1 < widget.pages.length
                      ? () => _turn(1)
                      : null,
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.md),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${_index + 1} / ${widget.pages.length}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ),
                ),
                ClayIconButton(
                  icon: Icons.chevron_right_rounded,
                  tooltip: 'Page précédente',
                  onPressed: _index > 0 ? () => _turn(-1) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Deux listes autour de la page courante : pas d'estimation des hauteurs
/// d'image ni de téléchargement des pages précédentes au changement de mode.
class _Webtoon extends StatefulWidget {
  const _Webtoon({super.key, required this.pages, required this.start});
  final List<Uri> pages;
  final int start;

  @override
  State<_Webtoon> createState() => _WebtoonState();
}

class _WebtoonState extends State<_Webtoon> {
  final _keys = <int, GlobalKey>{};
  static const _center = ValueKey('page-courante');

  int visiblePage() {
    final viewport = context.findRenderObject() as RenderBox;
    for (final entry in _keys.entries) {
      final box = entry.value.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final y = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
      if (y <= 0 && y + box.size.height > 0) return entry.key;
    }
    return widget.start;
  }

  Widget _page(int i) => _PageImage(
    key: _keys.putIfAbsent(i, GlobalKey.new),
    url: widget.pages[i],
    index: i,
    continuous: true,
  );

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 900),
      child: CustomScrollView(
        center: _center,
        slivers: [
          SliverList.builder(
            itemCount: widget.start,
            itemBuilder: (_, i) => _page(widget.start - 1 - i),
          ),
          SliverList.builder(
            key: _center,
            itemCount: widget.pages.length - widget.start,
            itemBuilder: (_, i) => _page(widget.start + i),
          ),
        ],
      ),
    ),
  );
}

class _PageImage extends ConsumerStatefulWidget {
  const _PageImage({
    super.key,
    required this.url,
    required this.index,
    this.continuous = false,
  });
  final Uri url;
  final int index;
  final bool continuous;

  @override
  ConsumerState<_PageImage> createState() => _PageImageState();
}

class _PageImageState extends ConsumerState<_PageImage> {
  int _attempt = 0;

  @override
  Widget build(BuildContext context) {
    final transport = ref.watch(sourceTransportProvider);
    return LayoutBuilder(
      builder: (context, constraints) => Image(
        image: SourceImage(widget.url, transport, constraints.maxWidth),
        key: ValueKey(_attempt),
        semanticLabel: 'Page ${widget.index + 1}',
        fit: widget.continuous ? BoxFit.fitWidth : BoxFit.contain,
        frameBuilder: (_, child, frame, _) => frame != null
            ? child
            : const AspectRatio(
                aspectRatio: MediaRatio.poster,
                child: _Loading(),
              ),
        errorBuilder: (_, _, _) => Center(
          child: SingleChildScrollView(
            child: _Failure(
              error: SourceException('Page ${widget.index + 1} indisponible.'),
              retry: () => setState(() => _attempt++),
            ),
          ),
        ),
      ),
    );
  }
}
