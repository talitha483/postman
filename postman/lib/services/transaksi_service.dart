import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:postman/models/response_data_map.dart';
import 'package:postman/models/response_data_list.dart';
import 'package:postman/models/user_login.dart';
import 'package:postman/services/url.dart' as url;

class TransaksiService {
  UserLogin userLogin = UserLogin();

  Future saveToDB(dataRequest) async {
    var uri = Uri.parse("${url.baseUrl}/user/transaksi");
    var user = await userLogin.getUserLogin();

    print("=== URL: $uri ===");
    print("=== TOKEN: ${user.token} ===");
    print("=== DATA: ${json.encode(dataRequest)} ===");

    if (user.status == false) {
      return ResponseDataMap(
        status: false,
        message: 'anda belum login / token invalid',
      );
    }

    Map<String, String> headers = {
      "Authorization": 'Bearer ${user.token}',
      'Content-Type': "application/json",
      "Accept": "application/json", // ✅ TAMBAH: paksa server return JSON
    };

    try {
      var simpanPesan = await http.post(
        uri,
        body: json.encode(dataRequest),
        headers: headers,
      );

      print("=== STATUS: ${simpanPesan.statusCode} ===");
      print("=== BODY: ${simpanPesan.body} ===");

      // ✅ Cek apakah response adalah HTML bukan JSON
      if (simpanPesan.body.trimLeft().startsWith('<')) {
        return ResponseDataMap(
          status: false,
          message: "Server error: endpoint tidak ditemukan (${simpanPesan.statusCode})",
        );
      }

      var data = json.decode(simpanPesan.body);

      if (simpanPesan.statusCode == 200) {
        if (data["status"] == true) {
          return ResponseDataMap(
            status: true,
            message: data["message"] ?? "pesan sudah diproses",
            data: data["data"] is Map ? data["data"] : null,
          );
        } else {
          return ResponseDataMap(status: false, message: data["message"]);
        }
      } else {
        return ResponseDataMap(
          status: false,
          message: "Error ${simpanPesan.statusCode}: ${data["message"] ?? simpanPesan.body}",
        );
      }
    } catch (e) {
      return ResponseDataMap(status: false, message: "fatal error $e");
    }
  }

  // =========================
  // 🔹 GET HISTORY TRANSAKSI
  // =========================
  Future<ResponseDataList> getHistory() async {
    var uri = Uri.parse("${url.baseUrl}/user/history_trans");
    var user = await userLogin.getUserLogin();

    if (user.status == false || user.token == null) {
      return ResponseDataList(
        status: false,
        message: 'anda belum login / token invalid',
      );
    }

    try {
      var response = await http.get(
        uri,
        headers: {
          "Authorization": "Bearer ${user.token}",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data["status"] == true) {
          return ResponseDataList(
            status: true,
            message: data["message"] ?? "Sukses",
            data: data["data"],
          );
        } else {
          return ResponseDataList(
            status: false,
            message: data["message"] ?? "Gagal memuat histori",
          );
        }
      }

      return ResponseDataList(
        status: false,
        message: "Error ${response.statusCode}",
      );
    } catch (e) {
      return ResponseDataList(
        status: false,
        message: "fatal error $e",
      );
    }
  }
}