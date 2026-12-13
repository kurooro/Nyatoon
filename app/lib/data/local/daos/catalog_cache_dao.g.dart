// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_cache_dao.dart';

// ignore_for_file: type=lint
mixin _$CatalogCacheDaoMixin on DatabaseAccessor<AppDatabase> {
  $CachedAnimesTable get cachedAnimes => attachedDatabase.cachedAnimes;
  $CachedEpisodesTable get cachedEpisodes => attachedDatabase.cachedEpisodes;
  $CachedSeasonsTable get cachedSeasons => attachedDatabase.cachedSeasons;
  $CachedHomeSectionsTable get cachedHomeSections =>
      attachedDatabase.cachedHomeSections;
  $EpisodeProgressTableTable get episodeProgressTable =>
      attachedDatabase.episodeProgressTable;
  CatalogCacheDaoManager get managers => CatalogCacheDaoManager(this);
}

class CatalogCacheDaoManager {
  final _$CatalogCacheDaoMixin _db;
  CatalogCacheDaoManager(this._db);
  $$CachedAnimesTableTableManager get cachedAnimes =>
      $$CachedAnimesTableTableManager(_db.attachedDatabase, _db.cachedAnimes);
  $$CachedEpisodesTableTableManager get cachedEpisodes =>
      $$CachedEpisodesTableTableManager(
        _db.attachedDatabase,
        _db.cachedEpisodes,
      );
  $$CachedSeasonsTableTableManager get cachedSeasons =>
      $$CachedSeasonsTableTableManager(_db.attachedDatabase, _db.cachedSeasons);
  $$CachedHomeSectionsTableTableManager get cachedHomeSections =>
      $$CachedHomeSectionsTableTableManager(
        _db.attachedDatabase,
        _db.cachedHomeSections,
      );
  $$EpisodeProgressTableTableTableManager get episodeProgressTable =>
      $$EpisodeProgressTableTableTableManager(
        _db.attachedDatabase,
        _db.episodeProgressTable,
      );
}
