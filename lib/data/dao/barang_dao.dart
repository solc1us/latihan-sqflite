import 'package:latihan_sqflite/data/database/db_helper.dart';
import 'package:latihan_sqflite/model/Barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required DbHelper dbHelper}) : _dbHelper = dbHelper;

  static const _table = DbHelper.tableBarang;

  Future<int> insert(Barang barang) async {
    final db = await _dbHelper.database;
    return db.insert(_table, barang.toMap());
  }

  Future<List<Barang>> getAll() async {
    final db = await _dbHelper.database;
    final barang = await db.query(_table, orderBy: 'nama DESC');

    return barang.map(Barang.fromMap).toList();
  }

  // UPDATE BARANG
  Future<int> update(Barang barang) async {
    final db = await _dbHelper.database;

    if (barang.id == null) {
      throw ArgumentError('ID barang tidak tersedia');
    }

    final data = barang.toMap()..remove('id');

    return db.update(_table, data, where: 'id = ?', whereArgs: [barang.id]);
  }

  // DELETE BARANG
  Future<int> delete(int id) async {
    final db = await _dbHelper.database;

    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
