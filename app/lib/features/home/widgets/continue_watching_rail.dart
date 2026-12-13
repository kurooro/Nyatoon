import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/continue_watching.dart';
import '../../../shared/widgets/clay/clay_button.dart';
import '../../../shared/widgets/clay/clay_chip.dart';
import '../../../shared/widgets/clay/clay_progress.dart';
import '../../../shared/widgets/clay/clay_tappable.dart';
import '../../catalog/menus/episode_menu.dart';
import 'home_rail.dart';
import '../../../shared/widgets/media/poster_card.dart';
import '../../../shared/widgets/media/smart_image.dart';

/// « Continuer à regarder » — la rangée la plus consultée de l'application.
///
/// Format 16:9 et non 2:3, contrairement au reste des rails : ce qu'on
/// reprend n'est pas une œuvre mais **un épisode à une seconde précise**, et
/// la vignette d'épisode est le seul visuel qui porte cette information.
class ContinueWatchingRail extends StatelessWidget {
  const ContinueWatchingRail({
    super.key,
    required this.items,
    required this.onResume,
    required this.onOpenAnime,
    this.onMarkWatched,
  });

  final List<ContinueWatchingItem> items;
  final void Function(ContinueWatchingItem item) onResume;
  final void Function(ContinueWatchingItem item) onOpenAnime;
  final void Function(ContinueWatchingItem item)? onMarkWatched;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final width = (MediaQuery.sizeOf(context).width - 2 * Space.md).clamp(
      1.0,
      336.0,
    );
    return HomeRail(
      title: 'Continuer à regarder',
      subtitle: 'repris à la seconde près, sur tous vos appareils',
      itemCount: items.length,
      itemWidth: width,
      itemHeight:
          width / MediaRatio.thumbnail +
          Space.md +
          MediaQuery.textScalerOf(context).scale(52),
      itemBuilder: (context, i) => ContinueWatchingContextMenu(
        // La tuile montre un épisode : son menu corrige l'épisode, et garde
        // l'œuvre à portée dans un sous-menu nommé.
        item: items[i],
        onMarkWatched: onMarkWatched == null
            ? null
            : () => onMarkWatched!(items[i]),
        child: ContinueCard(
          item: items[i],
          onResume: () => onResume(items[i]),
          onOpenAnime: () => onOpenAnime(items[i]),
          onMarkWatched: onMarkWatched == null
              ? null
              : () => onMarkWatched!(items[i]),
        ),
      ),
    );
  }
}

class ContinueCard extends StatelessWidget {
  const ContinueCard({
    super.key,
    required this.item,
    required this.onResume,
    required this.onOpenAnime,
    this.onMarkWatched,
  });

  final ContinueWatchingItem item;
  final VoidCallback onResume;
  final VoidCallback onOpenAnime;
  final VoidCallback? onMarkWatched;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final theme = Theme.of(context);
    final tone = animeTone(p, item.colorHex);
    final remaining = item.remainingSeconds;

    final position = formatDuration(Duration(seconds: item.progressSeconds));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            ClayTappable(
              onTap: onResume,
              hoverLift: 0,
              semanticLabel:
                  'Reprendre ${item.animeTitle}, ${item.label}, à $position',
              builder: (context, hovered, pressed) => ExcludeSemantics(
                child: ClipRRect(
                  borderRadius: Radii.rMd,
                  child: AspectRatio(
                    aspectRatio: MediaRatio.thumbnail,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        SmartImage(url: item.wideImageUrl, tone: tone),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                p.voidBg.withValues(alpha: hovered ? .42 : .12),
                                p.voidBg.withValues(alpha: 0.88),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: Space.xs,
                          left: Space.xs,
                          child: ClayBadge(
                            label: item.label,
                            tone: p.accentGlow,
                            emphasized: true,
                          ),
                        ),
                        Center(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: p.surfaceHigh,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(Space.xs),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                color: p.textHigh,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: Space.sm,
                          right: Space.sm,
                          bottom: Space.sm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                spacing: Space.xs,
                                children: [
                                  Text(
                                    position,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: p.textHigh,
                                    ),
                                  ),
                                  if (remaining != null)
                                    Text(
                                      'il reste ${Duration(seconds: remaining).inMinutes} min',
                                      style: theme.textTheme.labelSmall,
                                    ),
                                ],
                              ),
                              const SizedBox(height: Space.xs),
                              ClayProgressBar(value: item.progress, height: 4),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (onMarkWatched != null)
              Positioned(
                top: Space.xs,
                right: Space.xs,
                child: ClayIconButton(
                  icon: Icons.check_rounded,
                  tooltip: 'Marquer comme vu',
                  onPressed: onMarkWatched,
                  size: 48,
                ),
              ),
          ],
        ),
        const SizedBox(height: Space.sm),
        ClayTappable(
          onTap: onOpenAnime,
          semanticLabel: 'Voir la fiche de ${item.animeTitle}',
          hoverLift: 0,
          builder: (_, hovered, pressed) => ExcludeSemantics(
            child: Text(
              item.animeTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                color: hovered ? p.accent : p.textHigh,
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          item.episodeTitle ?? 'Épisode ${item.episodeNumber}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
