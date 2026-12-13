import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../shared/widgets/app_shell.dart';
import '../../shared/widgets/clay/clay_button.dart';
import '../../shared/widgets/clay/clay_field.dart';
import '../../shared/widgets/clay/clay_surface.dart';
import '../../shared/widgets/spatial/ambient_backdrop.dart';
import 'models.dart';
import 'source_controller.dart';

class SourcesScreen extends ConsumerStatefulWidget {
  const SourcesScreen({super.key});

  @override
  ConsumerState<SourcesScreen> createState() => _SourcesScreenState();
}

class _SourcesScreenState extends ConsumerState<SourcesScreen> {
  final _url = TextEditingController();
  final _filter = TextEditingController();
  List<ReadingSource> _found = [];
  String? _busy, _error;

  @override
  void dispose() {
    _url.dispose();
    _filter.dispose();
    super.dispose();
  }

  Future<void> _run(String label, Future<void> Function() task) async {
    if (_busy != null) return;
    setState(() {
      _busy = label;
      _error = null;
    });
    try {
      await task();
    } catch (e) {
      if (!mounted) return;
      final message = e is SourceException
          ? e.message
          : 'Impossible de traiter cette source. Vérifie le lien et réessaie.';
      _error = message;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _discover() => _run('Analyse du lien…', () async {
    final link = _url.text;
    _found = [];
    _filter.clear();
    final result = await ref.read(importerProvider).discover(sourceUri(link));
    if (!mounted || link != _url.text) return;
    if (result.isEmpty) {
      throw const SourceException(
        'Aucune source compatible trouvée dans ce dépôt.',
      );
    }
    _found = result;
  });

  Future<void> _install(ReadingSource source) =>
      _run('Vérification du catalogue…', () async {
        await ref.read(sourcesProvider.notifier).install(source);
        if (!mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('${source.name} apparaît dans la navigation.'),
              action: SnackBarAction(
                label: 'Ouvrir',
                onPressed: () {
                  if (mounted) context.go('/sources/${source.id}');
                },
              ),
            ),
          );
      });

  @override
  Widget build(BuildContext context) {
    final sources = ref.watch(sourcesProvider);
    final installed = sources.valueOrNull ?? const <ReadingSource>[];
    final ids = installed.map((s) => s.id).toSet();
    final text = Theme.of(context).textTheme;
    final query = _filter.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _found
        : _found
              .where(
                (s) => '${s.name} ${s.language} ${s.url.host}'
                    .toLowerCase()
                    .contains(query),
              )
              .toList();
    final ready = _busy == null && sources.hasValue;
    final controller = ref.read(sourcesProvider.notifier);
    return AmbientBackdrop(
      child: Material(
        type: MaterialType.transparency,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    AppShell.topInset,
                    Space.md,
                    Space.md,
                  ),
                  sliver: SliverList.list(
                    children: [
                      Row(
                        children: [
                          ClayIconButton(
                            icon: Icons.arrow_back_rounded,
                            tooltip: 'Paramètres',
                            onPressed: () {
                              if (context.canPop()) {
                                context.pop();
                              } else {
                                context.go('/settings');
                              }
                            },
                          ),
                          const SizedBox(width: Space.md),
                          Expanded(
                            child: Text('Sources', style: text.displaySmall),
                          ),
                        ],
                      ),
                      const SizedBox(height: Space.lg),
                      ClaySurface(
                        color: context.palette.surface,
                        padding: const EdgeInsets.all(Space.md),
                        borderRadius: Radii.rLg,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text('Ajouter une source', style: text.titleLarge),
                            const SizedBox(height: Space.xs),
                            Text(
                              'Colle le lien d’une source Nyanim ou d’un dépôt Mihon pour explorer ses catalogues.',
                              style: text.bodyMedium,
                            ),
                            const SizedBox(height: Space.md),
                            ClayTextField(
                              controller: _url,
                              icon: Icons.link_rounded,
                              hintText: 'https://…',
                              autocorrect: false,
                              enableSuggestions: false,
                              keyboardType: TextInputType.url,
                              onChanged: (_) {
                                if (_found.isNotEmpty || _error != null) {
                                  setState(() {
                                    _found = [];
                                    _error = null;
                                  });
                                }
                              },
                              onSubmitted: (_) => _discover(),
                            ),
                            const SizedBox(height: Space.sm),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ClayButton(
                                label: 'Analyser',
                                icon: Icons.travel_explore_rounded,
                                variant: ClayVariant.brand,
                                onPressed: ready ? _discover : null,
                                wrapLabel: true,
                              ),
                            ),
                            if (_busy != null) ...[
                              const SizedBox(height: Space.sm),
                              const LinearProgressIndicator(),
                              const SizedBox(height: Space.xs),
                              Text(_busy!),
                            ],
                            if (_error != null) ...[
                              const SizedBox(height: Space.sm),
                              Text(
                                _error!,
                                style: text.bodyMedium?.copyWith(
                                  color: context.palette.danger,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: Space.lg),
                      Text('Sur cet appareil', style: text.titleLarge),
                      const SizedBox(height: Space.sm),
                      if (sources.hasError)
                        TextButton(
                          onPressed: () => ref.invalidate(sourcesProvider),
                          child: const Text('Recharger les sources'),
                        )
                      else if (sources.isLoading)
                        const LinearProgressIndicator()
                      else if (installed.isEmpty)
                        Text(
                          'Les sources activées apparaîtront dans la navigation.',
                          style: text.bodyMedium,
                        ),
                      for (final s in installed)
                        _SourceRow(
                          source: s,
                          actions: [
                            if (s.enabled)
                              ClayIconButton(
                                icon: Icons.open_in_new,
                                tooltip: 'Ouvrir ${s.name}',
                                onPressed: () => context.go('/sources/${s.id}'),
                              ),
                            Semantics(
                              label: 'Activer ${s.name}',
                              child: Switch(
                                value: s.enabled,
                                onChanged: ready
                                    ? (value) => _run(
                                        'Enregistrement…',
                                        () =>
                                            controller.setEnabled(s.id, value),
                                      )
                                    : null,
                              ),
                            ),
                            ClayIconButton(
                              icon: Icons.delete_outline_rounded,
                              tooltip: 'Supprimer ${s.name}',
                              onPressed: ready
                                  ? () => _run(
                                      'Suppression…',
                                      () => controller.remove(s.id),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      if (_found.isNotEmpty) ...[
                        const SizedBox(height: Space.lg),
                        Text(
                          'Sources détectées · ${filtered.length}',
                          style: text.titleLarge,
                        ),
                        if (_found.length > 1) ...[
                          const SizedBox(height: Space.sm),
                          Text(
                            'Nyanim vérifie la compatibilité de chaque catalogue lors de l’installation. MangaDex et les sites Madara standard sont pris en charge.',
                            style: text.bodySmall,
                          ),
                          const SizedBox(height: Space.sm),
                          ClayTextField(
                            controller: _filter,
                            icon: Icons.search,
                            hintText: 'Nom, langue ou site',
                            onChanged: (_) => setState(() {}),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    0,
                    Space.md,
                    Space.xxxl,
                  ),
                  sliver: SliverList.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final s = filtered[index];
                      return _SourceRow(
                        source: s,
                        actions: [
                          if (ids.contains(s.id))
                            const Text('Déjà installée')
                          else
                            ClayButton(
                              label: 'Installer',
                              dense: true,
                              variant: ClayVariant.primary,
                              onPressed: ready ? () => _install(s) : null,
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SourceRow extends StatelessWidget {
  const _SourceRow({required this.source, required this.actions});
  final ReadingSource source;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(source.name, style: text.titleMedium),
        Text(
          '${source.language.toUpperCase()} · ${source.url.host}',
          style: text.bodySmall,
        ),
      ],
    );
    final controls = Wrap(
      spacing: Space.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: actions,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: ClaySurface(
        padding: const EdgeInsets.all(Space.md),
        child: LayoutBuilder(
          builder: (_, constraints) =>
              constraints.maxWidth < 460 ||
                  MediaQuery.textScalerOf(context).scale(14) > 19
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    title,
                    const SizedBox(height: Space.sm),
                    controls,
                  ],
                )
              : Row(
                  children: [
                    Expanded(child: title),
                    const SizedBox(width: Space.sm),
                    controls,
                  ],
                ),
        ),
      ),
    );
  }
}
