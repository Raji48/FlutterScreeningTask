import 'dart:convert';

import 'package:flutterscreeningtask/config/constants.dart';
import 'package:flutterscreeningtask/config/url_constants.dart';
import 'package:flutterscreeningtask/model/device_register_token.dart';
import 'package:http/http.dart' as http;

class DeviceRegisterService {
  Future<DeviceVisitorTokenResponse> getDeviceVisitedToken() async {
    final requestbody = jsonEncode({
      "action":"deviceRegister",
      "deviceRegister":{
        "deviceModel":"RMX3521",
        "deviceFingerprint":"realme/RMX3521/RE54E2L1:13/RKQ1.211119.001/S.f1bb32-7f7fa_1:user/release-keys",
        "deviceBrand":"realme",
        "deviceId":"RE54E2L1",
        "deviceName":"RMX3521_11_C.10",
        "deviceManufacturer":"realme",
        "deviceProduct":"RMX3521",
        "deviceSerialNumber":"unknown"
      }
    });

    final url = UrlConstants.baseUrl ;
    final headers = {
      'Content-Type': 'application/json',
      'authToken': authToken,
    };
    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: requestbody,
    );
    if (response.statusCode == 200) {
       final body = jsonDecode(response.body);
       DeviceVisitorTokenResponse responseData = DeviceVisitorTokenResponse.fromJson(body);
      return responseData;
    } else {
      throw "Unable to retrieve token.";
    }
  }
}