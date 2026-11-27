import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_sqflite/data/repo/barang_repo.dart';
import 'package:latihan_sqflite/model/Barang.dart';

class BarangController extends GetxController {
  final BarangRepo repo;

  BarangController({required this.repo});

  var listBarang = <Barang>[].obs;

  @override
  void onInit() {
    super.onInit();
    getBarang();
  }

  // READ BARANG
  Future<void> getBarang({bool showSuccess = true}) async {
    try {
      listBarang.value = await repo.getAll();

      if (showSuccess) {
        Get.snackbar(
          "Success",
          "Data barang berhasil diambil",
          backgroundColor: Colors.green,
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }

  // CREATE BARANG
  Future<void> tambahBarang(Barang barang) async {
    try {
      await repo.insert(barang);

      await getBarang(showSuccess: false);

      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil ditambahkan",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }

  // UPDATE BARANG
  Future<void> editBarang(Barang barang) async {
    try {
      final result = await repo.update(barang);

      if (result == 0) {
        throw StateError("Barang tidak ditemukan");
      }

      await getBarang(showSuccess: false);

      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil diubah",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }

  // DELETE BARANG
  Future<void> hapusBarang(int id) async {
    try {
      final result = await repo.delete(id);

      if (result == 0) {
        throw StateError("Barang tidak ditemukan");
      }

      await getBarang(showSuccess: false);

      Get.snackbar(
        "Success",
        "Data barang berhasil dihapus",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }
}
