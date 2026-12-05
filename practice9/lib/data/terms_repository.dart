import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/term.dart';
import 'term_database.dart';

// Контракт описывает операцию чтения каталога, необходимую экрану.
abstract interface class TermsRepository {
  Future<List<Term>> fetchTerms();
}

@LazySingleton(as: TermsRepository)
class DriftTermsRepository implements TermsRepository {
  DriftTermsRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<Term>> fetchTerms() async {
    // ORDER BY id сохраняет порядок вставки при каждом чтении.
    final query = _database.select(_database.terms)
      ..orderBy([(row) => OrderingTerm.asc(row.id)]);
    final rows = await query.get();

    // На выходе возвращаются обычные модели, а не сгенерированные строки БД.
    return List<Term>.unmodifiable(
      rows.map(
        (row) => Term(
          id: row.id,
          title: row.title,
          shortDescription: row.shortDescription,
          fullDescription: row.fullDescription,
          imagePath: row.imagePath,
        ),
      ),
    );
  }
}
