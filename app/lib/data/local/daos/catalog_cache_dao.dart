import 'package:drift/drift.dart';

import '../../../domain/entities/anime.dart';
import '../../../domain/entities/episode.dart';
import '../../../domain/entities/continue_watching.dart';
import '../../../domain/entities/simulcast_entry.dart';
import '../../../domain/repositories/catalog_repository.dart';
import '../database.dart';

part 'catalog_cache_dao.g.dart';

/// Accès au cache de catalogue.
///
/// Ce DAO ne participe **jamais** à la synchronisation : on peut vider ces
/// trois tables sans perdre une seule seconde de progression. Il ne sert
/// qu'à rendre l'interface instantanée et utilisable hors-ligne.
@DriftAccessor(
  tables: [
    CachedAnimes,
    CachedEpisodes,
    CachedSeasons,
    CachedHomeSections,
    EpisodeProgressTable,
  ],
)
class CatalogCacheDao extends DatabaseAccessor<AppDatabase>
    with _$CatalogCacheDaoMixin {
  CatalogCacheDao(super.db);

  /// Séparateur d'unité (U+001F). Ni un UUID ni un nom de genre ne peut le
  /// contenir, ce qui évite d'avoir à échapper quoi que ce soit.
  static const String _sep = '\u001F';

  // ── Écriture ──────────────────────────────────────────────────────────

  /// Fusionne des vignettes sans écraser ce qu'une fiche complète a déjà
  /// enregistré. Seul l'accueil enrichi garantit la résolution du bandeau.
  Future<void> upsertCards(
    List<AnimeCard> cards, {
    bool fromSearch = false,
  }) async {
    if (cards.isEmpty) return;
    final now = DateTime.now().toUtc();

    // Les vignettes de recherche et du planning peuvent être partielles.
    final ids = cards.map((c) => c.id).toList();
    final existing = {
      for (final row in await (select(
        cachedAnimes,
      )..where((t) => t.id.isIn(ids))).get())
        row.id: row,
    };

    await batch((b) {
      b.insertAllOnConflictUpdate(cachedAnimes, [
        for (final c in cards)
          CachedAnimesCompanion.insert(
            id: c.id,
            // /search renvoie un titre d'affichage, souvent français, qui
            // n'est pas forcément le titre canonique de la fiche.
            canonicalTitle: fromSearch
                ? existing[c.id]?.canonicalTitle ?? c.canonicalTitle
                : c.canonicalTitle,
            titleRomaji: Value.absentIfNull(c.titleRomaji),
            titleEnglish: Value.absentIfNull(c.titleEnglish),
            titleNative: Value.absentIfNull(c.titleNative),
            tmdbId: Value.absentIfNull(c.tmdbId),
            mediaType: Value.absentIfNull(c.mediaType),
            titleFr: Value(c.titleFr ?? existing[c.id]?.titleFr),
            coverImageUrl: Value.absentIfNull(c.coverImageUrl),
            bannerImageUrl: c.bannerUhd != null
                ? Value(c.bannerImageUrl)
                : existing[c.id]?.bannerImageUrl != null
                ? const Value.absent()
                : Value.absentIfNull(c.bannerImageUrl),
            uhdBannerUrl: c.bannerUhd == null
                ? const Value.absent()
                : Value(c.bannerUhd! ? c.bannerImageUrl : null),
            durationMinutes: c.bannerUhd == null
                ? Value.absentIfNull(c.durationMinutes)
                : Value(c.durationMinutes),
            logoImageUrl: c.bannerUhd == null
                ? Value.absentIfNull(c.logoImageUrl)
                : Value(c.logoImageUrl),
            colorHex: Value(c.colorHex),
            kind: Value(c.kind),
            status: Value(c.status),
            seasonYear: Value(c.seasonYear),
            averageScore: c.bannerUhd == null
                ? Value.absentIfNull(c.averageScore)
                : Value(c.averageScore),
            cachedAt: Value(now),
            synopsis: c.bannerUhd == null
                ? Value.absentIfNull(c.synopsis)
                : Value(c.synopsis),
            genresCsv: Value(
              c.genres.isEmpty
                  ? (existing[c.id]?.genresCsv ?? '')
                  : c.genres.join(_sep),
            ),
            // Le nombre local sert à vérifier l'intégrité de la fiche hors ligne.
            numberOfEpisodes: Value.absentIfNull(c.episodeCount),
          ),
      ]);
    });
  }

  /// Enregistre une fiche complète : l'œuvre et tous ses épisodes.
  Future<void> upsertAnime(Anime anime) async {
    final now = DateTime.now().toUtc();

    // Un lot atomique : une seule notification Drift, même pour une longue série.
    await batch((b) {
      b.insertAllOnConflictUpdate(cachedAnimes, [
        CachedAnimesCompanion.insert(
          id: anime.id,
          canonicalTitle: anime.canonicalTitle,
          titleRomaji: Value(anime.titleRomaji),
          titleEnglish: Value(anime.titleEnglish),
          titleNative: Value(anime.titleNative),
          titleFr: Value(anime.titleFr),
          synopsis: Value(anime.synopsis),
          genresCsv: Value(anime.genres.join(_sep)),
          coverImageUrl: Value(anime.coverImageUrl),
          bannerImageUrl: Value(anime.bannerImageUrl),
          uhdBannerUrl: anime.bannerUhd == null
              ? const Value.absent()
              : Value(anime.bannerUhd! ? anime.bannerImageUrl : null),
          durationMinutes: Value.absentIfNull(
            anime.episodeRunTime.where((n) => n > 0).firstOrNull,
          ),
          logoImageUrl: Value(anime.logoImageUrl),
          colorHex: Value(anime.colorHex),
          kind: Value(anime.kind),
          status: Value(anime.status),
          seasonYear: Value(anime.seasonYear),
          seasonName: Value(anime.seasonName),
          averageScore: Value(anime.averageScore),
          externalPopularity: Value(anime.externalPopularity),
          voteCount: Value(anime.voteCount),
          tagline: Value(anime.tagline),
          homepage: Value(anime.homepage),
          inProduction: Value(anime.inProduction),
          originalLanguage: Value(anime.originalLanguage),
          originCountryCsv: Value(anime.originCountry.join(_sep)),
          languagesCsv: Value(anime.languages.join(_sep)),
          numberOfEpisodes: Value(anime.numberOfEpisodes),
          numberOfSeasons: Value(anime.numberOfSeasons),
          episodeRunTimeCsv: Value(
            anime.episodeRunTime.map((e) => e.toString()).join(_sep),
          ),
          tmdbType: Value(anime.tmdbType),
          lastAirDate: Value(anime.lastAirDate),
          nextAiringAt: Value(anime.nextAiringAt),
          networksCsv: Value(anime.networks.join(_sep)),
          createdByCsv: Value(anime.createdBy.join(_sep)),
          tmdbId: Value.absentIfNull(anime.tmdbId),
          mediaType: Value.absentIfNull(anime.mediaType),
          episodeCount: Value(anime.episodes.length),
          cachedAt: Value(now),
        ),
      ]);
      b.deleteWhere(cachedSeasons, (t) => t.animeId.equals(anime.id));
      b.deleteWhere(cachedEpisodes, (t) => t.animeId.equals(anime.id));
      b.insertAll(cachedSeasons, [
        for (final s in anime.seasons)
          CachedSeasonsCompanion.insert(
            animeId: anime.id,
            seasonNumber: s.seasonNumber,
            title: Value(s.title),
            episodeCount: Value(s.episodeCount),
          ),
      ]);
      b.insertAllOnConflictUpdate(cachedEpisodes, [
        for (final e in anime.episodes)
          CachedEpisodesCompanion.insert(
            id: e.id,
            animeId: anime.id,
            seasonNumber: e.seasonNumber,
            episodeNumber: e.episodeNumber,
            title: Value(e.titleFr ?? e.title),
            titleFr: Value(e.titleFr),
            thumbnailUrl: Value(e.thumbnailUrl),
            stillImageUrl: Value(e.stillImageUrl),
            synopsis: Value(e.synopsis),
            overview: Value(e.overview),
            overviewFr: Value(e.overviewFr),
            tmdbVoteAverage: Value(e.tmdbVoteAverage),
            tmdbVoteCount: Value(e.tmdbVoteCount),
            durationSeconds: Value(e.durationSeconds),
            sourceCount: Value(e.sourceCount),
            airDate: Value(e.airDate),
            cachedAt: Value(now),
          ),
      ]);
    });
  }

  Future<void> replaceHomeSections(List<HomeSection> sections) async {
    final now = DateTime.now().toUtc();

    await transaction(() async {
      await upsertCards(sections.expand((s) => s.items).toList());
      await delete(cachedHomeSections).go();
      await batch((b) {
        b.insertAll(cachedHomeSections, [
          for (var i = 0; i < sections.length; i++)
            CachedHomeSectionsCompanion.insert(
              key: sections[i].key,
              title: sections[i].title,
              position: Value(i),
              animeIdsCsv: Value(sections[i].items.map((c) => c.id).join(_sep)),
              cachedAt: Value(now),
            ),
        ]);
      });
    });
  }

  // ── Lecture ───────────────────────────────────────────────────────────

  /// Les sections de l'accueil telles que persistées — émises avant tout
  /// appel réseau, puis ré-émises quand la réponse arrive.
  Stream<List<HomeSection>> watchHomeSections() {
    final query = customSelect(
      'SELECT * FROM cached_home_sections ORDER BY position',
      readsFrom: {cachedHomeSections, cachedAnimes},
    );

    return query.watch().asyncMap((result) async {
      final rows = result
          .map((row) => cachedHomeSections.map(row.data))
          .toList();
      if (rows.isEmpty) return const <HomeSection>[];
      final ids = rows.expand((row) => _split(row.animeIdsCsv)).toSet();
      final animes = await (select(
        cachedAnimes,
      )..where((table) => table.id.isIn(ids))).get();
      final byId = {for (final a in animes) a.id: _toCard(a)};

      return [
        for (final row in rows)
          HomeSection(
            key: row.key,
            title: row.title,
            items: [
              for (final id in _split(row.animeIdsCsv))
                if (byId[id] != null) byId[id]!,
            ],
          ),
      ];
    });
  }

  Stream<AnimeCard?> watchCard(String animeId) {
    return (select(cachedAnimes)..where((t) => t.id.equals(animeId)))
        .watchSingleOrNull()
        .map((row) => row == null ? null : _toCard(row));
  }

  Future<AnimeCard?> getCard(String animeId) async {
    final row = await (select(
      cachedAnimes,
    )..where((t) => t.id.equals(animeId))).getSingleOrNull();
    return row == null ? null : _toCard(row);
  }

  /// La progression reste celle de l'outbox locale, jamais celle de ce cache.
  Future<Anime?> getAnime(String id) => transaction(() async {
    final a = await (select(
      cachedAnimes,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (a == null || a.episodeCount == null || a.episodeCount == 0) return null;
    final episodes =
        await (select(cachedEpisodes)
              ..where((t) => t.animeId.equals(id))
              ..orderBy([
                (t) => OrderingTerm.asc(t.seasonNumber),
                (t) => OrderingTerm.asc(t.episodeNumber),
              ]))
            .get();
    if (episodes.length != a.episodeCount) return null;
    final seasons =
        await (select(cachedSeasons)
              ..where((t) => t.animeId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.seasonNumber)]))
            .get();
    return Anime(
      id: id,
      canonicalTitle: a.canonicalTitle,
      kind: a.kind,
      status: a.status,
      titleRomaji: a.titleRomaji,
      titleEnglish: a.titleEnglish,
      titleNative: a.titleNative,
      titleFr: a.titleFr,
      synopsis: a.synopsis,
      coverImageUrl: a.coverImageUrl,
      bannerImageUrl: a.bannerImageUrl,
      logoImageUrl: a.logoImageUrl,
      colorHex: a.colorHex,
      seasonYear: a.seasonYear,
      seasonName: a.seasonName,
      averageScore: a.averageScore,
      externalPopularity: a.externalPopularity,
      voteCount: a.voteCount,
      tagline: a.tagline,
      homepage: a.homepage,
      inProduction: a.inProduction,
      originalLanguage: a.originalLanguage,
      originCountry: _split(a.originCountryCsv),
      languages: _split(a.languagesCsv),
      numberOfEpisodes: a.numberOfEpisodes,
      numberOfSeasons: a.numberOfSeasons,
      episodeRunTime: _split(a.episodeRunTimeCsv).map(int.parse).toList(),
      tmdbType: a.tmdbType,
      mediaType: a.mediaType,
      lastAirDate: a.lastAirDate,
      nextAiringAt: a.nextAiringAt,
      networks: _split(a.networksCsv),
      createdBy: _split(a.createdByCsv),
      tmdbId: a.tmdbId,
      genres: _split(a.genresCsv),
      seasons: [
        for (final s in seasons)
          AnimeSeasonInfo(
            seasonNumber: s.seasonNumber,
            title: s.title,
            episodeCount: s.episodeCount,
          ),
      ],
      episodes: [
        for (final e in episodes)
          Episode(
            id: e.id,
            seasonNumber: e.seasonNumber,
            episodeNumber: e.episodeNumber,
            title: e.title,
            titleFr: e.titleFr,
            thumbnailUrl: e.thumbnailUrl,
            stillImageUrl: e.stillImageUrl,
            synopsis: e.synopsis,
            overview: e.overview,
            overviewFr: e.overviewFr,
            tmdbVoteAverage: e.tmdbVoteAverage,
            tmdbVoteCount: e.tmdbVoteCount,
            durationSeconds: e.durationSeconds,
            sourceCount: e.sourceCount,
            airDate: e.airDate,
          ),
      ],
    );
  });

  /// La rangée « Continuer à regarder ».
  ///
  /// Filtres volontairement stricts : on écarte ce qui est terminé, ce qui
  /// n'a pas dépassé une minute (un clic accidentel ne mérite pas une tuile)
  /// et ce qui dépasse 92 % — l'épisode est fini même sans le drapeau, parce
  /// que l'utilisateur a coupé pendant le générique.
  Stream<List<ContinueWatchingItem>> watchContinueWatching({int limit = 20}) {
    final query =
        select(episodeProgressTable).join([
            innerJoin(
              cachedEpisodes,
              cachedEpisodes.id.equalsExp(episodeProgressTable.episodeId),
            ),
            innerJoin(
              cachedAnimes,
              cachedAnimes.id.equalsExp(episodeProgressTable.animeId),
            ),
          ])
          ..where(
            episodeProgressTable.isCompleted.equals(false) &
                episodeProgressTable.isDeleted.equals(false) &
                episodeProgressTable.progressSeconds.isBiggerThanValue(60),
          )
          ..orderBy([OrderingTerm.desc(episodeProgressTable.updatedAt)])
          ..limit(limit);

    return query.watch().map((rows) {
      final items = <ContinueWatchingItem>[];
      for (final row in rows) {
        final progress = row.readTable(episodeProgressTable);
        final episode = row.readTable(cachedEpisodes);
        final anime = row.readTable(cachedAnimes);

        final duration = progress.durationSeconds ?? episode.durationSeconds;
        if (duration != null &&
            duration > 0 &&
            progress.progressSeconds / duration > 0.92) {
          continue;
        }

        items.add(
          ContinueWatchingItem(
            animeId: anime.id,
            episodeId: episode.id,
            animeTitle: anime.titleRomaji ?? anime.canonicalTitle,
            seasonNumber: episode.seasonNumber,
            episodeNumber: episode.episodeNumber,
            progressSeconds: progress.progressSeconds,
            durationSeconds: duration,
            updatedAt: progress.updatedAt,
            episodeTitle: episode.title,
            // `still_image_url` (l'image d'épisode TMDB) en second : elle est
            // renseignée pour la quasi-totalité des épisodes, là où
            // `thumbnail_url` ne l'est presque jamais. Sans ce repli, la tuile
            // « reprendre » retombait aussitôt sur le bandeau de l'œuvre, et
            // l'image propre à l'épisode — pourtant en cache — ne s'affichait
            // jamais.
            thumbnailUrl: episode.thumbnailUrl ?? episode.stillImageUrl,
            bannerImageUrl: anime.bannerImageUrl,
            coverImageUrl: anime.coverImageUrl,
            colorHex: anime.colorHex,
          ),
        );
      }
      return items;
    });
  }

  /// Les épisodes dont la date de diffusion tombe dans la fenêtre donnée —
  /// c'est ce qui alimente le calendrier « Simulcast ».
  ///
  /// Ce cache ne contient que les œuvres déjà ouvertes une fois (leur fiche
  /// complète a été chargée) : le calendrier n'est donc jamais menteur, mais
  /// il ne peut être exhaustif que si le serveur expose un jour un
  /// endpoint de planning dédié.
  Stream<List<SimulcastEntry>> watchAiringEpisodes({
    required DateTime from,
    required DateTime to,
  }) {
    final query = select(cachedEpisodes).join([
      innerJoin(
        cachedAnimes,
        cachedAnimes.id.equalsExp(cachedEpisodes.animeId),
      ),
    ])..where(cachedEpisodes.airDate.isBetweenValues(from, to));

    return query.watch().map(
      (rows) => [
        for (final row in rows)
          SimulcastEntry(
            anime: _toCard(row.readTable(cachedAnimes)),
            // Le cache ne retient qu'une date : l'heure vient du serveur,
            // qui la déduit des publications passées. D'où
            // `timeIsEstimated` à faux — cette voie de repli, utilisée
            // hors ligne, ne connaît que le jour.
            airsAt: row.readTable(cachedEpisodes).airDate!,
            episodeNumber: row.readTable(cachedEpisodes).episodeNumber,
          ),
      ],
    );
  }

  /// Index des métadonnées connues, pour parcourir le catalogue local.
  Stream<Map<String, AnimeCard>> watchCardIndex() {
    return select(cachedAnimes)
        .watch()
        .map((rows) => {for (final r in rows) r.id: _toCard(r)});
  }

  Stream<Map<String, AnimeCard>> watchLibraryCards() {
    final states = attachedDatabase.animeStates;
    final activeIds = selectOnly(states)
      ..addColumns([states.animeId])
      ..where(states.isDeleted.equals(false));
    return (select(cachedAnimes)..where((t) => t.id.isInQuery(activeIds)))
        .watch()
        .map((rows) => {for (final row in rows) row.id: _toCard(row)});
  }

  Future<Set<String>> cachedCardIds(List<String> ids) async {
    final query = selectOnly(cachedAnimes)
      ..addColumns([cachedAnimes.id])
      ..where(cachedAnimes.id.isIn(ids));
    return {for (final row in await query.get()) row.read(cachedAnimes.id)!};
  }

  static List<String> _split(String csv) =>
      csv.isEmpty ? const [] : csv.split(_sep);

  static AnimeCard _toCard(CachedAnime row) => AnimeCard(
    id: row.id,
    canonicalTitle: row.canonicalTitle,
    titleRomaji: row.titleRomaji,
    titleEnglish: row.titleEnglish,
    titleNative: row.titleNative,
    tmdbId: row.tmdbId,
    mediaType: row.mediaType,
    titleFr: row.titleFr,
    coverImageUrl: row.coverImageUrl,
    bannerImageUrl: row.bannerImageUrl,
    bannerUhd:
        row.uhdBannerUrl != null && row.bannerImageUrl == row.uhdBannerUrl,
    durationMinutes: row.durationMinutes,
    logoImageUrl: row.logoImageUrl,
    colorHex: row.colorHex,
    kind: row.kind,
    status: row.status,
    seasonYear: row.seasonYear,
    averageScore: scoreOnTen(row.averageScore),
    synopsis: row.synopsis,
    genres: _split(row.genresCsv),
    episodeCount: row.numberOfEpisodes ?? row.episodeCount,
  );
}
