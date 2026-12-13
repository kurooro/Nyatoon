import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../data/local/daos/anime_state_dao.dart';
import '../../data/local/daos/catalog_cache_dao.dart';
import '../../data/local/daos/episode_progress_dao.dart';
import '../../data/local/daos/sync_outbox_dao.dart';
import '../../data/local/database.dart';
import '../../data/remote/api_client.dart';
import '../../data/remote/ws_client.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/catalog_repository_impl.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/sync_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/sync_repository.dart';
import '../config/app_config.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    // Le trousseau « Data Protection » exige une signature avec équipe de
    // développement réelle (`errSecMissingEntitlement`, -34018) — absente
    // d'une compilation locale signée en ad hoc. Le trousseau historique
    // fonctionne sans cette exigence.
    mOptions: MacOsOptions(useDataProtectionKeyChain: false),
  );
});

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  final storage = TokenStorage(
    ref.watch(secureStorageProvider),
    serverUrl: ref.watch(appConfigProvider).apiBaseUrl,
  );
  ref.onDispose(storage.dispose);
  return storage;
});

final sessionChangesProvider = StreamProvider<AccountSession?>((ref) {
  return ref.watch(tokenStorageProvider).sessionChanges;
});

/// Fixe pour toute la durée de vie du conteneur de l'interface.
final accountSessionProvider = Provider<AccountSession?>((ref) => null);

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient(
    config: ref.watch(appConfigProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
    session: ref.watch(accountSessionProvider),
  );
  ref.onDispose(() => client.dio.close(force: true));
  return client;
});

final wsClientProvider = Provider<SyncWsClient>((ref) {
  final client = SyncWsClient(config: ref.watch(appConfigProvider));
  ref.onDispose(client.dispose);
  return client;
});

final databaseProvider = Provider<AppDatabase>((ref) {
  // La démonstration écrit par les DAO de production, dans un fichier qui
  // n'est pas celui de l'utilisateur : elle doit rester sans trace sur les
  // données réelles, à commencer par « Continuer à regarder » et l'outbox.
  final session = ref.watch(accountSessionProvider);
  final db = ref.watch(appConfigProvider).demo
       ? AppDatabase(fileName: 'nyatoon-demo.sqlite')
      : session == null
      ? AppDatabase.inMemory()
      : AppDatabase(fileName: session.databaseFile);
  ref.onDispose(db.close);
  return db;
});

final animeStateDaoProvider = Provider<AnimeStateDao>((ref) {
  return ref.watch(databaseProvider).animeStateDao;
});

final episodeProgressDaoProvider = Provider<EpisodeProgressDao>((ref) {
  return ref.watch(databaseProvider).episodeProgressDao;
});

/// Cache de catalogue — non synchronisé, purgeable sans perte.
final catalogCacheDaoProvider = Provider<CatalogCacheDao>((ref) {
  return ref.watch(databaseProvider).catalogCacheDao;
});

final syncOutboxDaoProvider = Provider<SyncOutboxDao>((ref) {
  return ref.watch(databaseProvider).syncOutboxDao;
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final storage = ref.watch(tokenStorageProvider);
  final client = ApiClient(
    config: ref.watch(appConfigProvider),
    tokenStorage: storage,
  );
  ref.onDispose(() => client.dio.close(force: true));
  return AuthRepositoryImpl(dio: client.dio, tokenStorage: storage);
});

final syncRepositoryProvider = Provider<SyncRepository>((ref) {
  final session = ref.watch(accountSessionProvider);
  final repository = SyncRepositoryImpl(
    dio: ref.watch(apiClientProvider).dio,
    apiClient: ref.watch(apiClientProvider),
    wsClient: ref.watch(wsClientProvider),
    session: session,
    animeStateDao: ref.watch(animeStateDaoProvider),
    episodeProgressDao: ref.watch(episodeProgressDaoProvider),
    outboxDao: ref.watch(syncOutboxDaoProvider),
  );
  session?.onClose.then((_) => repository.dispose());
  ref.onDispose(repository.dispose);
  return repository;
});

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepositoryImpl(
    api: ref.watch(apiClientProvider),
    cache: ref.watch(catalogCacheDaoProvider),
  );
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(
    dio: ref.watch(apiClientProvider).dio,
    cache: ref.watch(catalogCacheDaoProvider),
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(dio: ref.watch(apiClientProvider).dio);
});

/// État d'authentification observé par la garde du router
/// (`core/router/app_router.dart`).
final authStateProvider = Provider<bool>((ref) {
  return ref.watch(appConfigProvider).demo ||
      ref.watch(accountSessionProvider) != null;
});

/// Pont éphémère entre le résultat de connexion/inscription
/// (`needs_onboarding` renvoyé par le serveur) et la redirection du router
/// (`core/router/app_router.dart`). Remis à `false` par
/// `OnboardingController.submit()` une fois les préférences enregistrées.
final needsOnboardingProvider = StateProvider<bool>((ref) {
  return ref.watch(accountSessionProvider)?.needsOnboarding ?? false;
});
