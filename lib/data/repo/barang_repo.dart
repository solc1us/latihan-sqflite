import 'package:latihan_sqflite/data/dao/barang_dao.dart';
import 'package:latihan_sqflite/model/Barang.dart';

abstract class BarangRepo {
  Future<List<Barang>> getAll();

  Future<int> insert(Barang barang);

  // TAMBAHAN
  Future<int> update(Barang barang);

  Future<int> delete(int id);
}

class BarangRepoImpl implements BarangRepo {
  final BarangDao dao;

  BarangRepoImpl({required this.dao});

  @override
  Future<List<Barang>> getAll() {
    return dao.getAll();
  }

  @override
  Future<int> insert(Barang barang) {
    return dao.insert(barang);
  }

  // UPDATE BARANG
  @override
  Future<int> update(Barang barang) {
    return dao.update(barang);
  }

  // DELETE BARANG
  @override
  Future<int> delete(int id) {
    return dao.delete(id);
  }
}
