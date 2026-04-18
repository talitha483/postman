import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:postman/services/movie.dart';
import 'package:postman/widgets/alert.dart';

class TambahMovieView extends StatefulWidget {
  final String title;
  final dynamic item;

  const TambahMovieView({
    Key? key,
    required this.title,
    this.item,
  }) : super(key: key);

  @override
  State<TambahMovieView> createState() => _TambahMovieViewState();
}

class _TambahMovieViewState extends State<TambahMovieView> {
  final ProdukServices movie = ProdukServices();
  final formKey = GlobalKey<FormState>();

  final TextEditingController namaBarangController = TextEditingController();
  final TextEditingController hargaController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();
  final TextEditingController stokController = TextEditingController();

  File? selectedImage;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.item != null) {
      namaBarangController.text = widget.item.namaBarang ?? "";
      hargaController.text = widget.item.harga?.toString() ?? "";
      deskripsiController.text = widget.item.deskripsi ?? "";
      stokController.text = widget.item.stok?.toString() ?? "";
    }
  }

  Future<void> getImage() async {
    try {
      final img =
          await ImagePicker().pickImage(source: ImageSource.gallery);

      if (img != null) {
        setState(() {
          selectedImage = File(img.path);
        });
      }
    } catch (e) {
      print("ERROR PICK IMAGE: $e");
    }
  }

  Future<void> simpanData() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      var data = {
        "nama_barang": namaBarangController.text,
        "harga": hargaController.text,
        "deskripsi": deskripsiController.text,
        "stok": stokController.text,
      };

      var result = await movie.insertBarang(
        data,
        selectedImage,
        widget.item?.id,
      );

      if (result.status == true) {
        AlertMessage().showAlert(context, result.message, true);
        Navigator.pop(context, true);
      } else {
        AlertMessage().showAlert(context, result.message, false);
      }
    } catch (e) {
      AlertMessage().showAlert(context, "Terjadi error", false);
    } finally {
      setState(() => isLoading = false);
    }
  }

  Widget inputField(
      String label, TextEditingController controller,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF1C1C1C),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF48632)),
          ),
        ),
        validator: (value) =>
            value!.isEmpty ? 'Harus diisi' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFF0F0F0F),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              inputField("Nama Barang", namaBarangController),
              inputField("Harga", hargaController, isNumber: true),
              inputField("Deskripsi", deskripsiController),
              inputField("Stok", stokController, isNumber: true),

              const SizedBox(height: 10),

              /// BUTTON PILIH GAMBAR
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFF48632),
                  side: const BorderSide(color: Color(0xFFF48632)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: getImage,
                child: const Text("Pilih Gambar"),
              ),

              const SizedBox(height: 15),

              if (selectedImage != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(selectedImage!, height: 150),
                )
              else
                const Text(
                  "Belum ada gambar",
                  style: TextStyle(color: Colors.white54),
                ),

              const SizedBox(height: 25),

              /// BUTTON SIMPAN
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF48632),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: simpanData,
                  child: const Text(
                    "Simpan",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}