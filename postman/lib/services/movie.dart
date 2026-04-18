import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:postman/models/response_data_list.dart';
import 'package:postman/models/response_data_map.dart';
import 'package:postman/models/user_login.dart';
import 'package:postman/models/movie_model.dart';
import 'package:postman/services/url.dart' as url;

class ProdukServices {

  // =========================
  // 🔹 GET BARANG (AMAN)
  // =========================
  Future<ResponseDataList> getbarang() async {
    UserLogin userLogin = UserLogin();
    var user = await userLogin.getUserLogin();

    if (user.status == false || user.token == null) {
      return ResponseDataList(
        status: false,
        message: 'anda belum login / token invalid',
      );
    }

    var uri = Uri.parse("${url.baseUrl}/admin/getbarang");

    var response = await http.get(
      uri,
      headers: {  
        "Authorization": "Bearer ${user.token}",
        "Accept": "application/json",
      },
    );

    print("GET STATUS: ${response.statusCode}");
    print("GET BODY: ${response.body}");

    if (response.statusCode == 200) {
      var jsonData = json.decode(response.body);

      if (jsonData["status"] == true) {
        List<BarangModel> listProduk = (jsonData["data"] as List)
            .map((e) => BarangModel.fromJson(e))
            .toList();

        return ResponseDataList(
          status: true,
          message: jsonData["message"] ?? "success",
          data: listProduk,
        );
      }
    }

    return ResponseDataList(
      status: false,
      message: "gagal load produk",
    );
  }

  // =========================
  // 🔹 INSERT & UPDATE (FIXED)
  // =========================
  Future<ResponseDataMap> insertBarang(request, image, id) async {
    UserLogin userLogin = UserLogin();
    var user = await userLogin.getUserLogin();

    if (user.status == false || user.token == null) {
      return ResponseDataMap(
        status: false,
        message: "anda belum login / token invalid",
      );
    }

    Uri uri;

    // 🔥 cek insert / update
    if (id == null) {
      uri = Uri.parse("${url.baseUrl}/admin/insertbarang");
    } else {
      uri = Uri.parse("${url.baseUrl}/admin/updatebarang/$id");
    }

    var requestMultipart = http.MultipartRequest("POST", uri);

    // 🔐 HEADER (FIXED)
    requestMultipart.headers.addAll({
      "Authorization": "Bearer ${user.token}",
      "Accept": "application/json",
    });

    // 🔥 FIELD (FIX: pastikan string semua)
    requestMultipart.fields['nama_barang'] = request["nama_barang"].toString();
    requestMultipart.fields['deskripsi'] = request["deskripsi"].toString();
    requestMultipart.fields['harga'] = request["harga"].toString();
    requestMultipart.fields['stok'] = request["stok"].toString();

    // 📸 IMAGE (FIXED lebih aman)
    if (image != null) {
  requestMultipart.files.add(
    await http.MultipartFile.fromPath(
      'image',
      image.path,
    ),
  );
}

    var res = await requestMultipart.send();
    var result = await http.Response.fromStream(res);

    print("INSERT/UPDATE STATUS: ${res.statusCode}");
    print("INSERT/UPDATE BODY: ${result.body}");

    if (res.statusCode == 200) {
  var data = json.decode(result.body);

  print("PARSED DATA: $data");

  return ResponseDataMap(
    status: data["status"] ?? data["success"] ?? false,
    message: data["message"] ?? data["msg"] ?? "Berhasil",
  );
}

    return ResponseDataMap(
      status: false,
      message: "Error ${res.statusCode}",
    );
  }

  // =========================
  // 🔹 DELETE (SUDAH BENAR)
  // =========================
  Future<ResponseDataMap> deleteBarang(int? id) async {
    UserLogin userLogin = UserLogin();
    var user = await userLogin.getUserLogin();

    if (user.status == false || user.token == null) {
      return ResponseDataMap(
        status: false,
        message: "anda belum login / token invalid",
      );
    }

    var uri = Uri.parse("${url.baseUrl}/admin/hapusbarang/$id");

    var response = await http.delete(
      uri,
      headers: {
        "Authorization": "Bearer ${user.token}",
        "Accept": "application/json",
      },
    );

    print("DELETE STATUS: ${response.statusCode}");
    print("DELETE BODY: ${response.body}");

    if (response.statusCode == 200) {
      var data = json.decode(response.body);

      return ResponseDataMap(
        status: data["status"] ?? false,
        message: data["message"] ?? "response kosong",
      );
    }

    return ResponseDataMap(
      status: false,
      message: "Error ${response.statusCode}",
    );
  }
}