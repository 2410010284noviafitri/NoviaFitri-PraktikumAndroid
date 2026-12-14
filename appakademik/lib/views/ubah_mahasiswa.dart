import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/mahasiswa_controller.dart';
import '../models/mahasiswa.dart';

class EditMahasiswaView extends StatelessWidget {
  final MahasiswaController controller = Get.find();
  final Mahasiswa mahasiswa;

  final TextEditingController npmController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telpController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController tempatLahirController = TextEditingController();
  final TextEditingController tanggalLahirController = TextEditingController();
  final TextEditingController sexController = TextEditingController();

  EditMahasiswaView({super.key, required this.mahasiswa}) {
    npmController.text = mahasiswa.npm;
    namaController.text = mahasiswa.nama;
    emailController.text = mahasiswa.email;
    telpController.text = mahasiswa.telp;
    alamatController.text = mahasiswa.alamat;
    tempatLahirController.text = mahasiswa.tempatLahir;
    tanggalLahirController.text = mahasiswa.tanggalLahir;
    sexController.text = mahasiswa.sex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Mahasiswa")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: npmController,
              decoration: const InputDecoration(labelText: "NPM"),
            ),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: telpController,
              decoration: const InputDecoration(labelText: "Telepon"),
            ),
            TextField(
              controller: alamatController,
              decoration: const InputDecoration(labelText: "Alamat"),
            ),
            TextField(
              controller: tempatLahirController,
              decoration: const InputDecoration(labelText: "Tempat Lahir"),
            ),
            TextField(
              controller: tanggalLahirController,
              decoration: const InputDecoration(
                labelText: "Tanggal Lahir (YYYY-MM-DD)",
              ),
            ),
            TextField(
              controller: sexController,
              decoration: const InputDecoration(
                labelText: "Jenis Kelamin (L/P)",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final updatedMahasiswa = Mahasiswa(
                  id: mahasiswa.id,
                  npm: npmController.text,
                  nama: namaController.text,
                  email: emailController.text,
                  telp: telpController.text,
                  alamat: alamatController.text,
                  tempatLahir: tempatLahirController.text,
                  tanggalLahir: tanggalLahirController.text,
                  sex: sexController.text,
                  photo: mahasiswa.photo,
                );
                controller.ubahMahasiswa(mahasiswa.id!, updatedMahasiswa);
                Get.back();
              },
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}
