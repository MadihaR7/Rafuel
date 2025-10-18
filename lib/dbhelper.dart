import 'package:rafuel/model/fuelorder.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  late Database _database;

  DbHelper() {
    initdb();
  }

  Future<void> initdb() async {
    _database = await openDatabase(
      join(await getDatabasesPath(), "fuel_delivery.db"),
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute("""
          CREATE TABLE fuel_orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            fuelType TEXT,
            quantity REAL,
            address TEXT
          )
        """);
      },
    );
    print("Database created successfully");
  }

  Future<int> insert(FuelOrder order) async {
    return await _database.insert('fuel_orders', order.toMap());
  }

  Future<int> update(FuelOrder order) async {
    return await _database.update(
      'fuel_orders',
      order.toMap(),
      where: 'id = ?',
      whereArgs: [order.id],
    );
  }

  Future<List<FuelOrder>> getFuelOrders() async {
    final List<Map<String, dynamic>> maps = await _database.query('fuel_orders');
    return List.generate(maps.length, (i) {
      return FuelOrder.fromMap(maps[i]);
    });
  }

  Future<int> delete(FuelOrder order) async {
    return await _database.delete(
      'fuel_orders',
      where: 'id = ?',
      whereArgs: [order.id],
    );
  }
}

