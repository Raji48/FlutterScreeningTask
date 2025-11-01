class DeviceVisitorTokenResponse {
  DeviceVisitorTokenResponse({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });
  late final bool status;
  late final String message;
  late final int responseCode;
  late final Data data;

  DeviceVisitorTokenResponse.fromJson(Map<String, dynamic> json){
    status = json['status'];
    message = json['message'];
    responseCode = json['responseCode'];
    data = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['message'] = message;
    _data['responseCode'] = responseCode;
    _data['data'] = data.toJson();
    return _data;
  }
}

class Data {
  Data({
    required this.visitorToken,
  });
  late final String visitorToken;

  Data.fromJson(Map<String, dynamic> json){
    visitorToken = json['visitorToken'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['visitorToken'] = visitorToken;
    return _data;
  }
}