import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import '../../core/result.dart';
import '../../domain/entities/anime.dart';
import '../../domain/entities/user_anime_state.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/repositories/sync_repository.dart';
import '../search/browse_index.dart';

/// Les dernières fiches sont accessibles dès la construction du premier rendu.
/// Le remplacement du dépôt (changement de compte) jette aussi ces références.
final recentDetailsProvider = Provider((ref) {
  ref.watch(catalogRepositoryProvider);
  return <String, Anime>{};
});

final storedDetailProvider = FutureProvider.autoDispose.family<Anime?, String>((
  ref,
  id,
) {
  return ref.watch(catalogCacheDaoProvider).getAnime(id);
});

typedef DetailWrite = Future<Result<void, AppFailure>>;

/// La session termine la correction même si le dialogue est déjà fermé.
/// Une seule relecture alimente la fiche ouverte, la mémoire et Drift.
final editDetailProvider = Provider((ref) {
  final repository = ref.watch(catalogRepositoryProvider);
  var active = true;
  ref.onDispose(() => active = false);
  return (String id, DetailWrite Function(CatalogRepository) write) async {
    final result = await write(repository);
    if (!active || result.isErr) return result;
    ref.read(recentDetailsProvider).remove(id);
    final stored = storedDetailProvider(id);
    if (ref.exists(stored)) ref.invalidate(stored);
    ref.invalidate(searchRevisionProvider);
    try {
      // En debug, invalider un provider absent l'initialise avant de le jeter.
      final detail = animeDetailProvider(id);
      if (ref.exists(detail)) ref.invalidate(detail);
      await ref.read(detail.future);
    } on AppFailure {
      // L'écriture a réussi ; la fiche propose déjà de réessayer la lecture.
    }
    return result;
  };
});

final animeDetailProvider = FutureProvider.autoDispose.family<Anime, String>((
  ref,
  animeId,
) async {
  final recent = ref.watch(recentDetailsProvider);
  var active = true;
  ref.onDispose(() => active = false);
  final link = ref.keepAlive();
  final result = await ref
      .watch(catalogRepositoryProvider)
      .getAnime(animeId)
      .whenComplete(link.close);
  final anime = result.valueOrNull;
  if (anime == null) throw result.errorOrNull!;
  if (active) {
    recent.remove(animeId);
    recent[animeId] = anime;
    if (recent.length > 16) recent.remove(recent.keys.first);
  }
  return anime;
});

/// Vignette en cache — sert d'ossature à la fiche pendant que l'appel réseau
/// est en vol : titre, affiche et bandeau s'affichent immédiatement, seuls
/// les épisodes attendent.
final cachedCardProvider = StreamProvider.autoDispose.family((
  ref,
  String animeId,
) {
  return ref.watch(catalogCacheDaoProvider).watchCard(animeId);
});

/// État de bibliothèque de l'utilisateur pour cette œuvre.
final animeStateProvider = StreamProvider.autoDispose
    .family<UserAnimeState?, String>((ref, animeId) {
      return ref
          .watch(syncRepositoryProvider)
          .watchAnimeStates()
          .map(
            (states) => states
                .where((s) => s.animeId == animeId && !s.isDeleted)
                .firstOrNull,
          );
    });

/// Progressions locales de tous les épisodes d'une œuvre, indexées par
/// identifiant d'épisode — la liste d'épisodes s'en sert pour dessiner ses
/// barres de reprise sans une requête par ligne.
final animeEpisodeProgressProvider = StreamProvider.autoDispose
    .family<Map<String, UserEpisodeProgress>, String>((ref, animeId) {
      return ref
          .watch(episodeProgressDaoProvider)
          .watchByAnime(animeId)
          .map(
            (rows) => {
              for (final row in rows)
                row.episodeId: UserEpisodeProgress(
                  episodeId: row.episodeId,
                  animeId: row.animeId,
                  progressSeconds: row.progressSeconds,
                  durationSeconds: row.durationSeconds,
                  isCompleted: row.isCompleted,
                  completedAt: row.completedAt,
                  preferredReleaseId: row.preferredReleaseId,
                  preferredAudioLang: row.preferredAudioLang,
                  preferredSubLang: row.preferredSubLang,
                  isDeleted: row.isDeleted,
                  updatedAt: row.updatedAt,
                ),
            },
          );
    });

typedef LibraryWrite = Future<Result<LibraryChange, AppFailure>>;

UserAnimeState _newEntry(String animeId, DateTime now) => UserAnimeState(
  animeId: animeId,
  status: WatchStatus.planToWatch,
  totalWatchTimeSeconds: 0,
  episodesWatched: 0,
  updatedAt: now,
);

// Ne jamais déduire qu'un titre est absent d'un flux encore en chargement.
final addToLibraryProvider = Provider<LibraryWrite Function(String)>((ref) {
  final repo = ref.watch(syncRepositoryProvider);
  return (id) => repo.editAnimeState(
    id,
    (current) => current == null ? _newEntry(id, DateTime.now().toUtc()) : null,
    undoableAddition: true,
  );
});

final setWatchStatusProvider =
    Provider<LibraryWrite Function(String, WatchStatus)>((ref) {
      final repo = ref.watch(syncRepositoryProvider);
      return (id, status) => repo.editAnimeState(id, (current) {
        final now = DateTime.now().toUtc();
        return (current ?? _newEntry(id, now)).copyWith(
          status: status,
          startedAt:
              current?.startedAt ??
              (status == WatchStatus.watching ? now : null),
          completedAt: status == WatchStatus.completed
              ? now
              : current?.completedAt,
          updatedAt: now,
        );
      });
    });

final toggleFavoriteProvider = Provider<LibraryWrite Function(String)>((ref) {
  final repo = ref.watch(syncRepositoryProvider);
  return (id) => repo.editAnimeState(id, (current) {
    final now = DateTime.now().toUtc();
    return (current ?? _newEntry(id, now)).copyWith(
      isFavorite: !(current?.isFavorite ?? false),
      updatedAt: now,
    );
  });
});
