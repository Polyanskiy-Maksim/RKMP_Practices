import 'package:flutter/material.dart';

import '../models/term.dart';
import '../theme/theme_toggle_action.dart';
import '../widgets/term_image.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.term});

  final Term term;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(term.title),
        actions: const [ThemeToggleAction()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // Сюда приходит тот же Term, который репозиторий загрузил из БД.
              Align(
                alignment: Alignment.centerLeft,
                child: TermImage(path: term.imagePath, size: 96),
              ),
              const SizedBox(height: 18),
              Text(
                term.title,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(term.shortDescription, style: textTheme.titleMedium),
              const SizedBox(height: 16),
              Text(
                term.fullDescription,
                style: const TextStyle(fontSize: 17, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
