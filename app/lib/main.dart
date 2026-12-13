import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_config.dart';
import 'core/di/providers.dart';
import 'core/preview/demo_overrides.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/appearance_controller.dart';
import 'core/theme/desktop_icon.dart';
import 'data/remote/api_client.dart';
import 'features/sync/sync_scheduler.dart';

/// Rien, dans ce fichier, ne doit pouvoir empêcher `runApp`.
///
/// Une exception levée ici avant le premier rendu ne produit pas d'écran
/// d'erreur Flutter : elle produit une **fenêtre noire**, sans le moindre
/// indice pour l'utilisateur. L'initialisation du lecteur vidéo et le
/// remplissage du jeu de démonstration sont donc isolés : s'ils échouent,
/// l'application démarre quand même, dégradée mais utilisable.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/Inter-OFL.txt');
    yield LicenseEntryWithLineBreaks(const ['Inter'], license);
  });

  final config = AppConfig.fromEnvironment();

  final container = ProviderContainer(
    overrides: config.demo ? demoOverrides() : const [],
  );

  if (config.demo) {
    try {
      await seedDemo(container);
    } catch (error, stack) {
      debugPrint('Jeu de démonstration non chargé : $error');
      debugPrintStack(stackTrace: stack);
    }
  }

  runApp(
    UncontrolledProviderScope(container: container, child: const NyatoonApp()),
  );
}

class NyatoonApp extends ConsumerWidget {
  const NyatoonApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    if (config.demo) return const _SessionApp();
    final session = ref.watch(sessionChangesProvider).valueOrNull;
    // Un conteneur indépendant jette aussi les anciennes valeurs des
    // FutureProvider/StreamProvider, même lorsqu'un résultat arrive en retard.
    return _SessionScope(
      key: ObjectKey(session),
      overrides: [
        appConfigProvider.overrideWithValue(config),
        appearanceControllerProvider.overrideWithValue(
          ref.watch(appearanceControllerProvider),
        ),
        authRepositoryProvider.overrideWithValue(
          ref.watch(authRepositoryProvider),
        ),
        tokenStorageProvider.overrideWithValue(ref.watch(tokenStorageProvider)),
        accountSessionProvider.overrideWithValue(session),
      ],
    );
  }
}

class _SessionScope extends StatefulWidget {
  const _SessionScope({required super.key, required this.overrides});

  final List<Override> overrides;

  @override
  State<_SessionScope> createState() => _SessionScopeState();
}

class _SessionScopeState extends State<_SessionScope> {
  late final _container = ProviderContainer(overrides: widget.overrides);

  @override
  void dispose() {
    _container.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => UncontrolledProviderScope(
    container: _container,
    child: const _SessionApp(),
  );
}

class _SessionApp extends ConsumerWidget {
  const _SessionApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AccountSession? session = ref.watch(accountSessionProvider);
    if (session != null && !ref.watch(appConfigProvider).demo) {
      ref.watch(syncSchedulerProvider);
      ref.watch(_realtimeProvider);
    }
    final router = ref.watch(routerProvider);

    return ValueListenableBuilder(
      valueListenable: ref.watch(appearanceControllerProvider),
      builder: (context, appearance, _) => MaterialApp.router(
        title: 'Nyatoon',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(seed: appearance.palette.seed),
        darkTheme: AppTheme.dark(seed: appearance.palette.seed),
        themeMode: appearance.mode,
        themeAnimationDuration:
            appearance.reduceMotion || MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : kThemeAnimationDuration,
        builder: (context, child) {
          final media = MediaQuery.of(context);
          return MediaQuery(
            data: media.copyWith(
              disableAnimations:
                  media.disableAnimations || appearance.reduceMotion,
            ),
            child: DesktopIcon(appearance: appearance, child: child!),
          );
        },
        routerConfig: router,
      ),
    );
  }
}

final _realtimeProvider = Provider<void>((ref) {
  final repository = ref.watch(syncRepositoryProvider);
  repository.connectRealtime();
  ref.onDispose(repository.disconnectRealtime);
});
