import '../models/term.dart';

// Локальные данные заменяют API или базу данных в этой практической работе.
const List<Term> terms = [
  Term(
    title: 'API',
    shortDescription: 'Интерфейс для взаимодействия программ',
    fullDescription:
        'API (Application Programming Interface) — набор правил и спецификаций, '
        'по которым одна программа может взаимодействовать с другой.',
  ),
  Term(
    title: 'HTTP',
    shortDescription: 'Протокол передачи гипертекста',
    fullDescription:
        'HTTP (HyperText Transfer Protocol) — протокол прикладного уровня '
        'для передачи данных в интернете.',
  ),
  Term(
    title: 'JSON',
    shortDescription: 'Текстовый формат обмена данными',
    fullDescription:
        'JSON (JavaScript Object Notation) — лёгкий текстовый формат '
        'обмена данными человеко-читаемого вида.',
  ),
];
