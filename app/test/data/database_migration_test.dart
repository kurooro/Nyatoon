import 'dart:io';

import 'package:nyatoon/data/local/database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final version in [1, 2, 3, 4, 5, 6, 7, 8]) {
    test(
      'migration Drift v$version : garde cache et travail local, reprend le delta',
      () async {
        final directory = await Directory.systemTemp.createTemp(
          'anima-migration-',
        );
        addTearDown(() => directory.delete(recursive: true));
        final file = File('${directory.path}/history.sqlite');
        final old = AppDatabase.forTesting(
          NativeDatabase(
            file,
            setup: (db) {
              db.execute('PRAGMA synchronous = OFF');
            },
          ),
        );
        try {
          await old.syncOutboxDao.writeCursor(99);
          await old.syncOutboxDao.enqueue(
            SyncOutboxCompanion.insert(
              entityType: OutboxEntityType.episodeProgress,
              entityKey: 'episode',
              payloadJson: '{}',
              clientRequestId: 'old-request',
            ),
          );
          await old.episodeProgressDao.upsert(
            EpisodeProgressTableCompanion.insert(
              episodeId: 'episode',
              animeId: 'anime',
              updatedAt: DateTime.utc(2026),
            ),
          );
          await old.customStatement(
            "INSERT INTO cached_animes (id, canonical_title) VALUES ('anime', 'Titre')",
          );
          for (final column in [
            'uhd_banner_url',
            'duration_minutes',
            if (version < 8) 'media_type',
          ]) {
            await old.customStatement(
              'ALTER TABLE cached_animes DROP COLUMN $column',
            );
          }
          // La v6 simule une migration interrompue après l'ajout de la colonne.
          if (version < 6) {
            await old.customStatement(
              'ALTER TABLE sync_cursor DROP COLUMN pending_batch_end',
            );
          }
          if (version < 5) {
            for (final column in [
              'title_english',
              'title_native',
              'season_name',
              'external_popularity',
              'vote_count',
              'tagline',
              'homepage',
              'in_production',
              'original_language',
              'origin_country_csv',
              'languages_csv',
              'number_of_episodes',
              'number_of_seasons',
              'episode_run_time_csv',
              'tmdb_type',
              'last_air_date',
              'next_airing_at',
              'networks_csv',
              'created_by_csv',
              'tmdb_id',
            ]) {
              await old.customStatement(
                'ALTER TABLE cached_animes DROP COLUMN $column',
              );
            }
            for (final column in [
              'title_fr',
              'still_image_url',
              'synopsis',
              'overview',
              'overview_fr',
              'tmdb_vote_average',
              'tmdb_vote_count',
            ]) {
              await old.customStatement(
                'ALTER TABLE cached_episodes DROP COLUMN $column',
              );
            }
          }
          if (version < 6) {
            await old.customStatement(
              'ALTER TABLE cached_animes DROP COLUMN title_fr',
            );
          }
          if (version < 4) {
            await old.customStatement(
              'ALTER TABLE cached_animes DROP COLUMN logo_image_url',
            );
          }
          if (version < 3) {
            await old.customStatement('DROP TABLE cached_seasons');
            await old.customStatement(
              'ALTER TABLE cached_episodes DROP COLUMN air_date',
            );
          }
          if (version == 1) {
            await old.customStatement('DROP TABLE cached_animes');
            await old.customStatement('DROP TABLE cached_episodes');
            await old.customStatement('DROP TABLE cached_home_sections');
          }
          await old.customStatement('PRAGMA user_version = $version');
        } finally {
          await old.close();
        }

        final db = AppDatabase.forTesting(NativeDatabase(file));
        try {
          expect(await db.syncOutboxDao.readCursor(), version < 7 ? null : 99);
          expect(
            (await db.syncOutboxDao.stageBatch()).single.entityKey,
            'episode',
          );
          expect(
            await db.episodeProgressDao.getByEpisode('episode'),
            isNotNull,
          );
          final cache = await db.select(db.cachedAnimes).get();
          if (version > 1) {
            expect(cache.single.canonicalTitle, 'Titre');
          } else {
            expect(cache, isEmpty);
          }
          expect(await db.select(db.cachedEpisodes).get(), isEmpty);
        } finally {
          await db.close();
        }
      },
    );
  }
}
