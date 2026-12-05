import 'package:drift/drift.dart';

// Drift создаёт TermRow для строки SQLite, отдельно от модели Term.
@DataClassName('TermRow')
class Terms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();

  // Значение по умолчанию позволяет добавить колонку в уже заполненную БД.
  TextColumn get imagePath =>
      text().withDefault(const Constant('assets/terms/term.png'))();
}
