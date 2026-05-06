import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:postman/models/response_data_list.dart';
import 'package:postman/models/response_data_map.dart';
import 'package:postman/models/user_login.dart';
import 'package:postman/models/movie_model.dart';
import 'package:postman/services/url.dart' as url;

class ProdukServices {

  // =========================
  // 🔹 GET BARANG ADMIN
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
  // 🔹 GET BARANG USER ✅ (FIX DIPINDAH KE DALAM CLASS)
  // =========================
  Future<ResponseDataList> getBarangUser() async {
    var uri = Uri.parse("${url.baseUrl}/user/getbarang");

    UserLogin userLogin = UserLogin();
    var user = await userLogin.getUserLogin();

    if (user.status == false || user.token == null) {
      return ResponseDataList(
        status: false,
        message: 'anda belum login / token invalid',
      );
    }

    var response = await http.get(
      uri,
      headers: {
        "Authorization": "Bearer ${user.token}",
        "Accept": "application/json",
      },
    );

    print("USER GET STATUS: ${response.statusCode}");
    print("USER GET BODY: ${response.body}");

    if (response.statusCode == 200) {
      var data = json.decode(response.body);

      if (data["status"] == true) {
        List<BarangModel> listBarang = (data["data"] as List)
            .map((r) => BarangModel.fromJson(r))
            .toList();

        return ResponseDataList(
          status: true,
          message: 'success load data',
          data: listBarang,
        );
      } else {
        return ResponseDataList(
          status: false,
          message: 'Failed load data',
        );
      }
    }

    return ResponseDataList(
      status: false,
      message:
          "gagal load barang dengan code error ${response.statusCode}",
    );
  }

  // =========================
  // 🔹 INSERT & UPDATE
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

    if (id == null) {
      uri = Uri.parse("${url.baseUrl}/admin/insertbarang");
    } else {
      uri = Uri.parse("${url.baseUrl}/admin/updatebarang/$id");
    }

    var requestMultipart = http.MultipartRequest("POST", uri);

    requestMultipart.headers.addAll({
      "Authorization": "Bearer ${user.token}",
      "Accept": "application/json",
    });

    requestMultipart.fields['nama_barang'] =
        request["nama_barang"].toString();
    requestMultipart.fields['deskripsi'] =
        request["deskripsi"].toString();
    requestMultipart.fields['harga'] =
        request["harga"].toString();
    requestMultipart.fields['stok'] =
        request["stok"].toString();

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

    if (res.statusCode == 200) {
      var data = json.decode(result.body);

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
  // 🔹 DELETE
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