// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'anime_state_dao.dart';

// ignore_for_file: type=lint
mixin _$AnimeStateDaoMixin on DatabaseAccessor<AppDatabase> {
  $AnimeStatesTable get animeStates => attachedDatabase.animeStates;
  AnimeStateDaoManager get managers => AnimeStateDaoManager(this);
}

class AnimeStateDaoManager {
  final _$AnimeStateDaoMixin _db;
  AnimeStateDaoManager(this._db);
  $$AnimeStatesTableTableManager get animeStates =>
      $$AnimeStatesTableTableManager(_db.attachedDatabase, _db.animeStates);
}
