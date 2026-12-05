// Модель для экрана. Её можно использовать без импорта Drift.
class Term {
  const Term({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.imagePath,
  });

  final int id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String imagePath;
}
