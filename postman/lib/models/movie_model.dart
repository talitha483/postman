import 'package:postman/services/url.dart' as url;

class BarangModel {
  int? id;
  String? namaBarang;
  String? deskripsi;
  int? stok;
  double? harga;
  String? image;

  BarangModel({
    required this.id,
    required this.namaBarang,
    required this.deskripsi,
    required this.stok,
    required this.harga,
    required this.image,
  });

  BarangModel.fromJson(Map<String, dynamic> parsedJson) {
    id = parsedJson["id"];
    namaBarang = parsedJson["nama_barang"];
    deskripsi = parsedJson["deskripsi"];
    stok = parsedJson["stok"];
    harga = parsedJson["harga"].toDouble();
    image = "${url.BaseUrlTanpaAPi}/${parsedJson["image"]}";
  }
}