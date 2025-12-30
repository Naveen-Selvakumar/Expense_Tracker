import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Future<Database> getDB() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, "expense.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute("""
        CREATE TABLE expenses(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          amount REAL,
          category TEXT,
          date TEXT
        )
        """);
      },
    );
  }
}
