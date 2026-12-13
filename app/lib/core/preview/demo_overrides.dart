import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_repository_impl.dart';
import '../di/providers.dart';
import 'demo_data.dart';
import 'demo_settings_repository.dart';

/// Substitutions du mode démonstration.
///
/// Le compte, ses préférences et le catalogue sont fictifs. La base locale,
/// la jointure « Continuer à regarder » et l'outbox utilisent le code de production.
List<Override> demoOverrides() => [
  authRepositoryProvider.overrideWithValue(DemoAuthRepository()),
  catalogRepositoryProvider.overrideWithValue(DemoCatalogRepository()),
  settingsRepositoryProvider.overrideWith(
    (ref) => DemoSettingsRepository(
      preview: (url, {limit = 10}) =>
          SettingsRepositoryImpl(dio: ref.read(apiClientProvider).dio)
              .previewFeed(url, limit: limit),
    ),
  ),
];

/// Remplit les tables locales une fois au démarrage.
Future<void> seedDemo(ProviderContainer container) {
  return DemoCatalog.seed(
    container.read(catalogCacheDaoProvider),
    container.read(episodeProgressDaoProvider),
  );
}
