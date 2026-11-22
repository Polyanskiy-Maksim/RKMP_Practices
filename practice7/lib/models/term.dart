// Описывает один элемент учебного списка терминов.
class Term {
  const Term({
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
  });

  final String title;
  final String shortDescription;
  final String fullDescription;
}
