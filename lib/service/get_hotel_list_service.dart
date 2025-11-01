
import 'dart:convert';

import 'package:flutterscreeningtask/config/constants.dart';
import 'package:flutterscreeningtask/config/url_constants.dart';
import 'package:flutterscreeningtask/model/hotel_list.dart';
import 'package:http/http.dart' as http;

class GetHotelListServiceService {
  Future<PropertyList> getHotelList() async {
    final url = UrlConstants.baseUrl ;
    final requestbody = jsonEncode({
        "action":"popularStay",
        "popularStay":{
        "limit":10, //maximum 10
        "entityType":"Any", //hotel, resort, Home Stay, Camp_sites/tent, Any
        "filter":{
        "searchType":"byCity", //byCity, byState, byCountry, byRandom,
        "searchTypeInfo":{
        "country":"India",
        "state": "Jharkhand",
        "city":"Jamshedpur"
    }
    },
        "currency":"INR"
    }});

    final headers = {
      'Content-Type': 'application/json',
      'authToken': authToken,
      'visitorToken': "7a1f-1c7c-d871-aaf9-5ada-a1a0-abac-ccae",

    };

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: requestbody,
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      PropertyList responseData = PropertyList.fromJson(body);
      return responseData;
    } else {
      throw "Unable to retrieve token.";
    }
  }
}