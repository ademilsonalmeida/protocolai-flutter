import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Preferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Cópia das respostas da API, para leitura sem conexão.
class CachedComplaints extends Table {
  TextColumn get id => text()();
  TextColumn get status => text()();
  DateTimeColumn get registeredAt => dateTime()();
  TextColumn get summary => text()();
  TextColumn get detail => text().nullable()();

  /// Quando a cópia foi gravada, para uma listagem lenta não desfazer uma
  /// gravação mais nova.
  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedDeadlines extends Table {
  IntColumn get position => integer()();
  TextColumn get body => text()();

  @override
  Set<Column<Object>> get primaryKey => {position};
}

/// Registros criados no aparelho, na ordem em que devem ser enviados.
class OutboxItems extends Table {
  IntColumn get sequence => integer().autoIncrement()();
  TextColumn get id => text().unique()();
  TextColumn get complaintId => text()();
  TextColumn get kind => textEnum<OutboxKind>()();
  TextColumn get body => text()();
  TextColumn get rejection => text().nullable()();
}

enum OutboxKind { complaint, contact }

@DriftDatabase(
  tables: [Preferences, CachedComplaints, CachedDeadlines, OutboxItems],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  static QueryExecutor _open() => driftDatabase(
    name: 'protocolai',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
  );

  @override
  int get schemaVersion => 1;

  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);

  Future<String?> readPreference(String key) async {
    final query = select(preferences)..where((row) => row.key.equals(key));
    return (await query.getSingleOrNull())?.value;
  }

  Future<void> writePreference(String key, String value) => into(
    preferences,
  ).insertOnConflictUpdate(PreferencesCompanion.insert(key: key, value: value));

  /// Apaga tudo o que pertence a uma pessoa.
  Future<void> clear() => transaction(() async {
    for (final table in allTables) {
      await delete(table).go();
    }
  });

  /// Emite o resultado de [read] agora e a cada mudança em [tables].
  Stream<T> watchTables<T>(
    Set<TableInfo<Table, Object?>> tables,
    Future<T> Function() read,
  ) {
    // O drift compartilha streams com o mesmo SQL. Os nomes no comentário
    // impedem que um observador receba avisos das tabelas de outro.
    final names = tables.map((table) => table.actualTableName).join(', ');
    return customSelect(
      'SELECT 1 /* $names */',
      readsFrom: tables,
    ).watch().asyncMap((_) => read());
  }
}
