import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

import 'terms_table.dart';

part 'term_database.g.dart';

@lazySingleton
@DriftDatabase(tables: [Terms])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
    : super(
        driftDatabase(
          name: 'practice8_terms',
          web: DriftWebOptions(
            // В браузере SQLite загружается как WASM и работает в воркере.
            sqlite3Wasm: Uri.base.resolve('sqlite3.wasm'),
            driftWorker: Uri.base.resolve('drift_worker.dart.js'),
          ),
        ),
      );

  // Отдельное соединение позволяет проверить миграцию на старой схеме.
  AppDatabase.forConnection(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    // При первом открытии создаём сразу актуальную схему и заполняем её.
    onCreate: (m) => transaction(() async {
      await m.createAll();
      await _insertInitialTerms();
    }),
    onUpgrade: (m, from, to) => transaction(() async {
      if (from < 2) {
        // В версии 1 у терминов были только id, название и описания.
        await m.addColumn(terms, terms.imagePath);

        // Проставляем картинки известным терминам, сохраняя исходные строки.
        for (final entry in _imagesByTitle.entries) {
          await (update(terms)..where((row) => row.title.equals(entry.key)))
              .write(TermsCompanion(imagePath: Value(entry.value)));
        }
      }
    }),
  );

  static const _imagesByTitle = {
    'API': 'assets/terms/api.png',
    'HTTP': 'assets/terms/http.png',
    'JSON': 'assets/terms/json.png',
  };

  Future<void> _insertInitialTerms() {
    // Пакетная вставка выполняется один раз внутри onCreate.
    return batch((batch) {
      batch.insertAll(terms, [
        TermsCompanion.insert(
          title: 'API',
          shortDescription: 'Интерфейс для взаимодействия программ',
          fullDescription:
              'API (Application Programming Interface) — набор правил, '
              'по которым одна программа обращается к другой. Например, '
              'приложение погоды запрашивает у сервиса прогноз для города.',
          imagePath: Value(_imagesByTitle['API']!),
        ),
        TermsCompanion.insert(
          title: 'HTTP',
          shortDescription: 'Протокол передачи гипертекста',
          fullDescription:
              'HTTP (Hypertext Transfer Protocol) — протокол, по которому '
              'клиент отправляет запрос серверу и получает ответ. '
              'Браузер использует HTTP или HTTPS для загрузки страниц.',
          imagePath: Value(_imagesByTitle['HTTP']!),
        ),
        TermsCompanion.insert(
          title: 'JSON',
          shortDescription: 'Текстовый формат обмена данными',
          fullDescription:
              'JSON (JavaScript Object Notation) — текстовый формат '
              'для передачи структурированных данных. Часто сервер '
              'возвращает JSON, а приложение преобразует его в свои объекты.',
          imagePath: Value(_imagesByTitle['JSON']!),
        ),
      ]);
    });
  }
}
