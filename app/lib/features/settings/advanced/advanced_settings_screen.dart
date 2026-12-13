import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/remote/failures.dart';
import '../../../domain/repositories/settings_repository.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/clay/clay_button.dart';
import '../../../shared/widgets/clay/clay_field.dart';
import '../../../shared/widgets/clay/clay_surface.dart';
import '../../../shared/widgets/spatial/ambient_backdrop.dart';
import 'advanced_settings_controller.dart';
import '../playback_cache.dart';

/// Réglages avancés : flux RSS personnels.
///
/// Deux garde-fous imposés par `app/README.md` et conservés ici :
/// « Tester » montre le résultat **avant** d'enregistrer, et
/// « Réinitialiser aux réglages par défaut » reste visible en permanence —
/// c'est ce qui rend acceptable d'exposer des réglages aussi fins.
class AdvancedSettingsScreen extends ConsumerWidget {
  const AdvancedSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final feeds = ref.watch(feedsProvider);
    final theme = Theme.of(context).textTheme;
    final compact = MediaQuery.sizeOf(context).width < 600;
    final gutter = compact ? Space.md : Space.gutter;

    return AmbientBackdrop(
      tone: p.brand,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          gutter,
          AppShell.topInset + Space.lg,
          gutter,
          Space.xxxl,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: ClayButton(
                    label: 'Paramètres',
                    icon: Icons.arrow_back_rounded,
                    variant: ClayVariant.ghost,
                    dense: true,
                    wrapLabel: true,
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : context.go('/settings'),
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  'Réglages avancés',
                  style: compact ? theme.headlineMedium : theme.displaySmall,
                ),
                const SizedBox(height: Space.xs),
                Text(
                  'Ajoutez vos flux RSS au catalogue. Ils restent privés et ne sont visibles que sur votre compte.',
                  style: theme.bodyMedium,
                ),
                const SizedBox(height: Space.xxl),
                Text('Vos flux', style: theme.headlineSmall),
                const SizedBox(height: Space.md),
                feeds.when(
                  skipLoadingOnRefresh: feeds.hasValue,
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, _) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ErrorNote(
                        message: _feedError(
                          'Impossible de charger vos flux.',
                          error,
                        ),
                      ),
                      const SizedBox(height: Space.sm),
                      ClayButton(
                        label: 'Réessayer',
                        icon: Icons.refresh_rounded,
                        wrapLabel: true,
                        onPressed: () => ref.invalidate(feedsProvider),
                      ),
                    ],
                  ),
                  data: (items) => items.isEmpty
                      ? Text(
                          'Aucun flux personnel. Les flux par défaut du '
                          'serveur restent actifs.',
                          style: theme.bodyMedium,
                        )
                      : Column(
                          children: [
                            for (final f in items)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: Space.sm,
                                ),
                                child: _FeedRow(feed: f),
                              ),
                          ],
                        ),
                ),
                const SizedBox(height: Space.xxl),
                Text('Ajouter un flux', style: theme.headlineSmall),
                const SizedBox(height: Space.xs),
                Text(
                  'Testez l’adresse pour voir les œuvres reconnues avant d’enregistrer.',
                  style: theme.bodyMedium,
                ),
                const SizedBox(height: Space.md),
                const _AddFeedForm(),
                const SizedBox(height: Space.xxl),
                Divider(color: p.hairline),
                const SizedBox(height: Space.lg),
                Text(
                  'Revenir aux réglages de lecture par défaut conserve vos flux personnels et votre progression.',
                  style: theme.bodySmall,
                ),
                const SizedBox(height: Space.md),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: _ResetPreferencesButton(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResetPreferencesButton extends ConsumerStatefulWidget {
  const _ResetPreferencesButton();

  @override
  ConsumerState<_ResetPreferencesButton> createState() =>
      _ResetPreferencesButtonState();
}

class _ResetPreferencesButtonState
    extends ConsumerState<_ResetPreferencesButton> {
  bool _pending = false;

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        insetPadding: const EdgeInsets.all(Space.md),
        title: const Text('Réinitialiser les préférences de lecture ?'),
        content: const Text(
          'Les réglages de langue, qualité, codecs, taille de fichier, sources et économie de données de ce compte reprendront leurs valeurs par défaut sur tous vos appareils. Vos flux et votre progression seront conservés.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirmer la réinitialisation'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted || _pending) return;
    setState(() => _pending = true);
    final cache = ref.read(playbackCacheProvider);
    final result = await ref
        .read(settingsRepositoryProvider)
        .resetPreferences();
    if (result.isOk) cache.saved(null);
    if (!mounted) return;
    setState(() => _pending = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.errorOrNull?.message ??
              'Préférences de lecture réinitialisées.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ClayButton(
    label: _pending ? 'Réinitialisation…' : 'Réinitialiser',
    icon: Icons.restore_rounded,
    variant: ClayVariant.danger,
    wrapLabel: true,
    onPressed: _pending ? null : _confirmReset,
  );
}

class _FeedRow extends StatelessWidget {
  const _FeedRow({required this.feed});

  final FeedListItem feed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return ClaySurface(
      depth: Depth.content,
      color: p.surface,
      borderRadius: Radii.rMd,
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        children: [
          Icon(
            feed.enabled ? Icons.rss_feed_rounded : Icons.pause_rounded,
            size: 20,
            color: feed.enabled ? p.swarmExcellent : p.textLow,
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(feed.name, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  feed.url,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (feed.healthLabel.isNotEmpty) ...[
                  const SizedBox(height: Space.xs),
                  Text(
                    feed.healthLabel,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddFeedForm extends ConsumerStatefulWidget {
  const _AddFeedForm();

  @override
  ConsumerState<_AddFeedForm> createState() => _AddFeedFormState();
}

class _AddFeedFormState extends ConsumerState<_AddFeedForm> {
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  FeedPreviewResult? _preview;
  String? _error;
  String? _confirmation;
  int _testId = 0;
  int _draftRevision = 0;
  bool _testing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  void _edit({required bool urlChanged}) {
    setState(() {
      _draftRevision++;
      _error = null;
      _confirmation = null;
      if (urlChanged) {
        // Même un aller-retour vers l’adresse initiale invalide le test.
        _testId++;
        _testing = false;
        _preview = null;
      }
    });
  }

  String? _validatedUrl() {
    final url = _urlController.text.trim();
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.host.isEmpty ||
        !(uri.isScheme('https') || uri.isScheme('http')) ||
        url.contains(RegExp(r'\s'))) {
      setState(() {
        _error = 'Saisissez une adresse complète commençant par https:// ou http://.';
      });
      return null;
    }
    return url;
  }

  Future<void> _test() async {
    final url = _validatedUrl();
    if (url == null || _testing) return;
    final testId = ++_testId;
    setState(() {
      _testing = true;
      _preview = null;
      _error = null;
      _confirmation = null;
    });
    try {
      final result = await ref
          .read(settingsRepositoryProvider)
          .previewFeed(url);
      if (!mounted || testId != _testId) return;
      setState(() {
        _testing = false;
        _preview = result.valueOrNull;
        if (result.errorOrNull case final failure?) {
          _error = 'Test impossible. ${failure.message}';
        }
      });
    } catch (error) {
      if (!mounted || testId != _testId) return;
      setState(() {
        _testing = false;
        _error = _feedError('Test impossible.', error);
      });
    }
  }

  Future<void> _save() async {
    if (_testing || ref.read(addFeedControllerProvider).isLoading) return;
    final url = _validatedUrl();
    if (url == null) return;
    final name = _nameController.text.trim();
    if (name.runes.length < 2 || name.runes.length > 128) {
      setState(() => _error = 'Choisissez un nom de 2 à 128 caractères.');
      return;
    }
    setState(() {
      _error = null;
      _confirmation = null;
    });
    final revision = _draftRevision;
    await ref.read(addFeedControllerProvider.notifier).addFeed(name, url);
    if (!mounted || revision != _draftRevision) return;
    final error = ref.read(addFeedControllerProvider).error;
    setState(() {
      if (error != null) {
        _error = _feedError('Enregistrement impossible.', error);
        return;
      }
      _confirmation = 'Flux enregistré.';
      _nameController.clear();
      _urlController.clear();
      _preview = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final saving = ref.watch(addFeedControllerProvider).isLoading;
    final name = ClayTextField(
      controller: _nameController,
      label: 'Nom',
      hintText: 'Mon flux perso',
      icon: Icons.label_outline_rounded,
      textInputAction: TextInputAction.next,
      onChanged: (_) => _edit(urlChanged: false),
    );
    final url = ClayTextField(
      controller: _urlController,
      label: 'URL du flux',
      hintText: 'https://…/rss',
      icon: Icons.link_rounded,
      keyboardType: TextInputType.url,
      autocorrect: false,
      enableSuggestions: false,
      onChanged: (_) => _edit(urlChanged: true),
    );

    return ClaySurface(
      depth: Depth.raised,
      color: p.surface,
      borderRadius: Radii.rLg,
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, constraints) => constraints.maxWidth < 560
                ? Column(
                    children: [
                      name,
                      const SizedBox(height: Space.md),
                      url,
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: name),
                      const SizedBox(width: Space.md),
                      Expanded(flex: 2, child: url),
                    ],
                  ),
          ),
          const SizedBox(height: Space.md),
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              ClayButton(
                label: _testing ? 'Test en cours…' : 'Tester',
                icon: Icons.science_outlined,
                wrapLabel: true,
                onPressed: _testing || saving ? null : _test,
              ),
              ClayButton(
                label: saving ? 'Enregistrement…' : 'Enregistrer',
                icon: Icons.check_rounded,
                variant: ClayVariant.primary,
                wrapLabel: true,
                onPressed: _testing || saving ? null : _save,
              ),
            ],
          ),
          if (_error != null || _confirmation != null) ...[
            const SizedBox(height: Space.md),
            Semantics(
              liveRegion: true,
              child: _error != null
                  ? _ErrorNote(message: _error!)
                  : Text(_confirmation!),
            ),
          ],
          if (_preview case final preview?) ...[
            const SizedBox(height: Space.md),
            _FeedPreview(preview: preview),
          ],
        ],
      ),
    );
  }
}

class _FeedPreview extends StatelessWidget {
  const _FeedPreview({required this.preview});

  final FeedPreviewResult preview;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ClaySurface(
      relief: ClayRelief.inset,
      depth: Depth.content,
      color: context.palette.surfaceSunken,
      borderRadius: Radii.rMd,
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              preview.summary.isNotEmpty
                  ? preview.summary
                  : 'Éléments lus : ${preview.itemsSeen}. Œuvres reconnues : '
                        '${preview.worksDetected}. À vérifier : ${preview.needsReview}.',
              style: text.titleSmall,
            ),
          ),
          if (preview.itemsSeen == 0 && preview.rows.isEmpty) ...[
            const SizedBox(height: Space.sm),
            Text(
              'Aucun élément à afficher. Vérifiez l’adresse ou réessayez plus tard.',
              style: text.bodySmall,
            ),
          ],
          for (final row in preview.rows) ...[
            const SizedBox(height: Space.sm),
            Text(
              row.recognized ? row.workTitle : row.rawTitle,
              style: text.bodyMedium,
            ),
            if (row.note.isNotEmpty || !row.recognized)
              Text(
                row.note.isEmpty ? 'Œuvre non reconnue.' : row.note,
                style: text.bodySmall,
              ),
          ],
        ],
      ),
    );
  }
}

String _feedError(String action, Object error) {
  final detail = error is DioException
      ? failureFromDio(error).message
      : 'Réessayez dans un instant.';
  return '$action $detail';
}

class _ErrorNote extends StatelessWidget {
  const _ErrorNote({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Text(
    message,
    style: Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: context.palette.danger),
  );
}
