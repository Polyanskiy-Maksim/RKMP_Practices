import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/term.dart';
import '../theme/theme_toggle_action.dart';
import '../routes.dart';
import '../widgets/term_image.dart';
import 'terms_list/bloc/terms_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _loadTerms(BuildContext context) {
    // UI сообщает блоку о действии, но не загружает список самостоятельно.
    context.read<TermsBloc>().add(const LoadTermsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список ИТ-терминов'),
        actions: const [ThemeToggleAction()],
      ),
      body: BlocBuilder<TermsBloc, TermsState>(
        // При каждом новом состоянии блок пересобирает нужное содержимое.
        builder: (context, state) {
          return switch (state) {
            TermsInitial() => _MessageView(
              icon: Icons.menu_book_outlined,
              text: 'Список пока не загружен',
              action: ElevatedButton.icon(
                onPressed: () => _loadTerms(context),
                icon: const Icon(Icons.list_alt),
                label: const Text('Показать ИТ-термины'),
              ),
            ),
            TermsLoading() => const _MessageView(
              icon: Icons.hourglass_top,
              text: 'Загружаем список терминов…',
              action: CircularProgressIndicator(),
            ),
            TermsError(:final message) => _MessageView(
              icon: Icons.error_outline,
              text: message,
              action: ElevatedButton.icon(
                onPressed: () => _loadTerms(context),
                icon: const Icon(Icons.refresh),
                label: const Text('Повторить'),
              ),
            ),
            TermsLoaded(:final terms) => _TermsList(terms: terms),
          };
        },
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    required this.icon,
    required this.text,
    required this.action,
  });

  final IconData icon;
  final String text;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(text, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            action,
          ],
        ),
      ),
    );
  }
}

class _TermsList extends StatelessWidget {
  const _TermsList({required this.terms});

  final List<Term> terms;

  @override
  Widget build(BuildContext context) {
    if (terms.isEmpty) {
      return const Center(child: Text('Список пуст'));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        final horizontalPadding = isWide ? 32.0 : 16.0;
        if (isWide) {
          return GridView.builder(
            padding: EdgeInsets.all(horizontalPadding),
            itemCount: terms.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 12,
              childAspectRatio: 3.6,
            ),
            itemBuilder: (context, index) => _TermTile(term: terms[index]),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.all(horizontalPadding),
          itemCount: terms.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) => _TermTile(term: terms[index]),
        );
      },
    );
  }
}

class _TermTile extends StatelessWidget {
  const _TermTile({required this.term});

  final Term term;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: TermImage(path: term.imagePath, size: 44),
        title: Text(term.title),
        subtitle: Text(term.shortDescription),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // В маршрут передаётся выбранный объект, чтобы показать его описание.
          Navigator.of(context).pushNamed(Routes.detail, arguments: term);
        },
      ),
    );
  }
}
