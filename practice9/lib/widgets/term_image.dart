import 'package:flutter/material.dart';

// Один виджет показывает путь из БД и в каталоге, и на странице термина.
class TermImage extends StatelessWidget {
  const TermImage({super.key, required this.path, required this.size});

  final String path;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        // Если ресурса нет, карточка остаётся читаемой.
        errorBuilder: (_, _, _) => SizedBox.square(
          dimension: size,
          child: const Icon(Icons.description_outlined),
        ),
      ),
    );
  }
}
