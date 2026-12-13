import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/appearance_controller.dart';
import '../../domain/entities/anime.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../shared/widgets/app_shell.dart';
import '../../shared/widgets/nyanim_state.dart';
import '../../shared/widgets/media/poster_card.dart';
import '../../shared/widgets/spatial/ambient_backdrop.dart';
import 'home_controller.dart';
import 'widgets/continue_watching_rail.dart';
import '../catalog/menus/anime_menu.dart';
import 'widgets/hero_carousel.dart';
import 'widgets/home_rail.dart';
import 'widgets/ranked_poster.dart';

/// Page d'accueil bureau.
///
/// Ordre de lecture délibéré : le carrousel géant capte, « Continuer à
/// regarder » sert l'usage réel (neuf ouvertures sur dix visent un épisode
/// déjà commencé), puis viennent les rails de découverte. Mettre la
/// découverte avant la reprise ferait scroller l'utilisateur à chaque
/// session pour retrouver ce qu'il regardait.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Rafraîchissement réseau en tâche de fond : jamais attendu par le rendu.
    final refresh = ref.watch(homeRefreshProvider);
    final cached = ref.watch(homeSectionsProvider);
    final watching = ref.watch(continueWatchingProvider);
    final sections = cached.valueOrNull ?? const [];
    final hero = ref.watch(heroItemsProvider);
    final continueItems = watching.valueOrNull ?? const [];

    void retry() {
      if (cached.hasError) ref.invalidate(homeSectionsProvider);
      if (watching.hasError) ref.invalidate(continueWatchingProvider);
      ref.invalidate(homeRefreshProvider);
    }

    if (!sections.any((s) => s.items.isNotEmpty) && continueItems.isEmpty) {
      return _ColdStart(
        loading: refresh.isLoading || cached.isLoading || watching.isLoading,
        failed: refresh.hasError || cached.hasError || watching.hasError,
        retry: retry,
      );
    }

    return ColoredBox(
      color: context.palette.canvas,
      child: CustomScrollView(
        slivers: [
          if (hero.isNotEmpty)
            SliverToBoxAdapter(
              child: ValueListenableBuilder(
                valueListenable: ref.watch(appearanceControllerProvider),
                builder: (context, appearance, _) => HeroCarousel(
                  items: hero,
                  interval: appearance.autoRotate ? appearance.interval : null,
                  onOpen: (card) =>
                      context.push('/catalog/${card.id}', extra: card),
                  onPlay: (card) => _play(context, ref, card),
                ),
              ),
            )
          else
            const SliverToBoxAdapter(
              child: SizedBox(height: AppShell.topInset),
            ),

          if (refresh.hasError && !refresh.isLoading)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.md,
                  Space.md,
                  0,
                ),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: Space.sm,
                  children: [
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        'Actualisation impossible. Dernier catalogue enregistré.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: retry,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            ),

          if (continueItems.isNotEmpty) ...[
            const SliverToBoxAdapter(child: SizedBox(height: Space.xl)),
            SliverToBoxAdapter(
              child: ContinueWatchingRail(
                items: continueItems,
                onResume: (item) => context.go(
                  '/player/${item.episodeId}?animeId=${item.animeId}',
                ),
                onOpenAnime: (item) => context.push(
                  '/catalog/${item.animeId}',
                  extra: item.toCard(),
                ),
                onMarkWatched: (item) =>
                    ref.read(markEpisodeWatchedProvider)(item),
              ),
            ),
          ],

          for (final section in sections)
            if (section.items.isNotEmpty) ...[
              const SliverToBoxAdapter(child: SizedBox(height: Space.xxl)),
              SliverToBoxAdapter(child: _SectionRail(section: section)),
            ],

          const SliverToBoxAdapter(child: SizedBox(height: Space.xxxl)),
        ],
      ),
    );
  }

  /// La reprise locale connaît l'épisode ; sinon la fiche résout l'autoplay.
  void _play(BuildContext context, WidgetRef ref, AnimeCard card) {
    final resume = (ref.read(continueWatchingProvider).valueOrNull ?? const [])
        .where((i) => i.animeId == card.id)
        .firstOrNull;

    if (resume != null) {
      context.go('/player/${resume.episodeId}?animeId=${resume.animeId}');
    } else {
      context.push('/catalog/${card.id}?autoplay=1', extra: card);
    }
  }
}

class _SectionRail extends ConsumerWidget {
  const _SectionRail({required this.section});

  final HomeSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressByAnime = {
      for (final item
          in ref.watch(continueWatchingProvider).valueOrNull ?? const [])
        item.animeId: item,
    };

    // Le top du mois se lit par rang, pas comme un rail de découverte : un
    // classement chiffré (façon Netflix) donne cette lecture d'un coup
    // d'œil, là où une simple rangée d'affiches identiques à toutes les
    // autres la faisait disparaître dans le reste de la page.
    final ranked = section.key == 'top_month';
    final items = ranked
        ? section.items.take(RankedPoster.count).toList()
        : section.items;

    return HomeRail(
      title: section.title,
      subtitle: _subtitleFor(section.key),
      itemCount: items.length,
      itemWidth: ranked
          ? RankedPoster.itemWidthFor(context, RankedPoster.count)
          : RankedPoster.posterWidth,
      itemWidthAt: ranked
          ? (i) => RankedPoster.itemWidthFor(context, i + 1)
          : null,
      itemHeight:
          RankedPoster.posterHeight +
          MediaQuery.textScalerOf(context).scale(72),
      itemBuilder: (context, i) {
        final card = items[i];
        final resume = progressByAnime[card.id];
        final poster = PosterCard(
          card: card,
          progress: resume?.progress,
          badge: resume?.label,
          onTap: () => context.push('/catalog/${card.id}', extra: card),
          onPlay: resume == null
              ? null
              : () => context.go(
                  '/player/${resume.episodeId}?animeId=${resume.animeId}',
                ),
        );
        final avecMenu = AnimeContextMenu(card: card, child: poster);
        return ranked ? RankedPoster(rank: i + 1, poster: avecMenu) : avecMenu;
      },
    );
  }

  static String? _subtitleFor(String key) => switch (key) {
    'for_you' => 'd\'après les œuvres que vous avez aimées',
    'top_month' => 'le plus regardé ces trente derniers jours',
    'current_season' => 'la saison en cours',
    'latest_episodes' => 'sorties les plus récentes',
    _ => null,
  };
}

class _ColdStart extends StatelessWidget {
  const _ColdStart({
    required this.loading,
    required this.failed,
    required this.retry,
  });

  final bool loading;
  final bool failed;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    return AmbientBackdrop(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              Space.md,
              AppShell.topInset,
              Space.md,
              Space.lg,
            ),
            sliver: SliverFillRemaining(
              hasScrollBody: false,
              child: loading
                  ? Center(
                      child: Semantics(
                        header: true,
                        liveRegion: true,
                        child: Text(
                          'Premier chargement du catalogue…',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    )
                  : NyanimState(
                      title: failed
                          ? 'Catalogue indisponible'
                          : 'Le catalogue est vide',
                      message: failed
                          ? 'Impossible de charger le catalogue. Réessayez dans un instant.'
                          : 'Aucune œuvre à afficher pour le moment.',
                      mascot: !failed,
                      icon: Icons.cloud_off_rounded,
                      action: failed ? 'Réessayer' : 'Actualiser',
                      onAction: retry,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
