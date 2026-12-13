import 'package:flutter/material.dart';

/// Écran de transition conservant les liens de reprise du prototype.
///
/// Le lecteur manga/webtoon sera ajouté avec les sources et le modèle de
/// chapitres. Cette étape évite de charger l'ancien lecteur vidéo du prototype
/// et fournit une destination stable aux cartes déjà présentes dans l'UI.
class ReaderPlaceholderScreen extends StatelessWidget {
  const ReaderPlaceholderScreen({
    required this.chapterId,
    super.key,
  });

  final String chapterId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lecteur Nyatoon')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.menu_book_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Chapitre $chapterId',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Le lecteur manga et webtoon sera disponible avec les sources Nyatoon.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
