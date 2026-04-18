import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_login.dart';
import '../models/response_data_map.dart';
import 'url.dart' as url;

class UserService {
  Future loginUser(data) async {
    var uri = Uri.parse(url.baseUrl + "/auth/login");
    var register = await http.post(uri, body: data);

    if (register.statusCode == 200) {
      var dataJson = json.decode(register.body);

      if (dataJson["status"] == true) {
        UserLogin userLogin = UserLogin(
          status: dataJson["status"],
          token: dataJson["token"],
          message: dataJson["message"],
          id: dataJson["user"]["id"],
          nama_user: dataJson["user"]["nama_user"],
          email: dataJson["user"]["email"],
          role: dataJson["user"]["role"],
        );

        await userLogin.prefs();

        ResponseDataMap response = ResponseDataMap(
          status: true,
          message: "Sukses login user",
          data: dataJson,
        );
        return response;
      } else {
        ResponseDataMap response = ResponseDataMap(
          status: false,
          message: 'Email dan password salah',
        );
        return response;
      }
    } else {
      ResponseDataMap response = ResponseDataMap(
        status: false,
        message:
            "gagal login user dengan code error ${register.statusCode}",
      );
      return response;
    }
  }

  Future registerUser(Map<String, String?> map) async {}
}


