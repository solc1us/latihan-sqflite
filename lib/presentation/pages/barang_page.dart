import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_sqflite/model/Barang.dart';
import 'package:latihan_sqflite/presentation/controller/barang_controller.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  // FORM TAMBAH DAN EDIT BARANG
  Future<void> showFormBarang(
    BuildContext context,
    BarangController controller, {
    Barang? barang,
  }) async {
    final formKey = GlobalKey<FormState>();

    String nama = barang?.nama ?? '';
    int harga = barang?.harga ?? 0;
    int stok = barang?.stok ?? 0;

    final hasil = await showDialog<Barang>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(barang == null ? "Tambah Barang" : "Edit Barang"),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    initialValue: barang?.nama,
                    decoration: const InputDecoration(labelText: "Nama Barang"),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Nama barang wajib diisi";
                      }
                      return null;
                    },
                    onSaved: (value) {
                      nama = value!.trim();
                    },
                  ),
                  TextFormField(
                    initialValue: barang?.harga.toString(),
                    decoration: const InputDecoration(labelText: "Harga"),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      final angka = int.tryParse(value?.trim() ?? '');

                      if (angka == null || angka < 0) {
                        return "Masukkan harga yang valid";
                      }

                      return null;
                    },
                    onSaved: (value) {
                      harga = int.parse(value!.trim());
                    },
                  ),
                  TextFormField(
                    initialValue: barang?.stok.toString(),
                    decoration: const InputDecoration(labelText: "Stok"),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      final angka = int.tryParse(value?.trim() ?? '');

                      if (angka == null || angka < 0) {
                        return "Masukkan stok yang valid";
                      }

                      return null;
                    },
                    onSaved: (value) {
                      stok = int.parse(value!.trim());
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();

                  final data = barang == null
                      ? Barang(nama: nama, harga: harga, stok: stok)
                      : barang.copyWith(nama: nama, harga: harga, stok: stok);

                  Navigator.pop(context, data);
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );

    if (hasil != null) {
      if (barang == null) {
        await controller.tambahBarang(hasil);
      } else {
        await controller.editBarang(hasil);
      }
    }
  }

  // DIALOG KONFIRMASI HAPUS BARANG
  Future<void> konfirmasiHapus(
    BuildContext context,
    BarangController controller,
    Barang barang,
  ) async {
    final id = barang.id;

    if (id == null) return;

    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Hapus Barang"),
          content: Text("Apakah Anda yakin ingin menghapus ${barang.nama}?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Hapus"),
            ),
          ],
        );
      },
    );

    if (konfirmasi == true) {
      await controller.hapusBarang(id);
    }
  }

  // HALAMAN UTAMA
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Barang Home")),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Daftar Barang",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.listBarang.isEmpty) {
                return const Center(child: Text("Belum ada data"));
              }

              return ListView.builder(
                itemCount: controller.listBarang.length,
                itemBuilder: (context, index) {
                  final barang = controller.listBarang[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      title: Text(barang.nama),
                      subtitle: Text(
                        "Harga: Rp ${barang.harga}\n"
                        "Stok: ${barang.stok}",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TOMBOL EDIT
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () {
                              showFormBarang(
                                context,
                                controller,
                                barang: barang,
                              );
                            },
                          ),

                          // TOMBOL DELETE
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              konfirmasiHapus(context, controller, barang);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),

      // TOMBOL TAMBAH BARANG
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showFormBarang(context, controller);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
