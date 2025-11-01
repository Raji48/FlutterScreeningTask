class PropertyList {
  PropertyList({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.data,
  });
  late final bool status;
  late final String message;
  late final int responseCode;
  late final List<Data> data;

  PropertyList.fromJson(Map<String, dynamic> json){
    status = json['status'] ?? false;
    message = json['message'] ?? "";
    responseCode = json['responseCode'] ??0 ;
    data = List.from(json['data']).map((e)=>Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['message'] = message;
    _data['responseCode'] = responseCode;
    _data['data'] = data.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
    required this.propertyName,
    required this.propertyStar,
    required this.propertyImage,
    required this.propertyCode,
    required this.propertyType,
    required this.propertyPoliciesAndAmmenities,
    required this.markedPrice,
    required this.staticPrice,
    required this.googleReview,
    required this.propertyUrl,
    required this.propertyAddress,
  });
  late final String propertyName;
  late final int propertyStar;
  late final String propertyImage;
  late final String propertyCode;
  late final String propertyType;
  late final PropertyPoliciesAndAmmenities propertyPoliciesAndAmmenities;
  late final MarkedPrice markedPrice;
  late final StaticPrice staticPrice;
  late final GoogleReview googleReview;
  late final String propertyUrl;
  late final PropertyAddress propertyAddress;

  Data.fromJson(Map<String, dynamic> json){
    propertyName = json['propertyName'] ?? '';
    propertyStar = json['propertyStar']?? 0;
    propertyImage = json['propertyImage'] ?? "";
    propertyCode = json['propertyCode']??"";
    propertyType = json['propertyType']??"";
    propertyUrl = json['propertyUrl'] ?? "";
   propertyAddress = PropertyAddress.fromJson(json['propertyAddress']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['propertyName'] = propertyName;
    _data['propertyStar'] = propertyStar;
    _data['propertyImage'] = propertyImage;
    _data['propertyCode'] = propertyCode;
    _data['propertyType'] = propertyType;
    _data['propertyPoliciesAndAmmenities'] = propertyPoliciesAndAmmenities.toJson();
    _data['markedPrice'] = markedPrice.toJson();
    _data['staticPrice'] = staticPrice.toJson();
    _data['googleReview'] = googleReview.toJson();
    _data['propertyUrl'] = propertyUrl;
    _data['propertyAddress'] = propertyAddress.toJson();
    return _data;
  }
}

class PropertyPoliciesAndAmmenities {
  PropertyPoliciesAndAmmenities({
    required this.present,
    required this.data,
  });
  late final bool present;
  late final Data data;

  PropertyPoliciesAndAmmenities.fromJson(Map<String, dynamic> json){
    present = json['present'];
    data = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['present'] = present;
    _data['data'] = data.toJson();
    return _data;
  }
}

class MarkedPrice {
  MarkedPrice({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });
  late final double amount;
  late final String displayAmount;
  late final String currencyAmount;
  late final String currencySymbol;

  MarkedPrice.fromJson(Map<String, dynamic> json){
    amount = json['amount'];
    displayAmount = json['displayAmount'];
    currencyAmount = json['currencyAmount'];
    currencySymbol = json['currencySymbol'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['amount'] = amount;
    _data['displayAmount'] = displayAmount;
    _data['currencyAmount'] = currencyAmount;
    _data['currencySymbol'] = currencySymbol;
    return _data;
  }
}

class StaticPrice {
  StaticPrice({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });
  late final int amount;
  late final String displayAmount;
  late final String currencyAmount;
  late final String currencySymbol;

  StaticPrice.fromJson(Map<String, dynamic> json){
    amount = json['amount'];
    displayAmount = json['displayAmount'];
    currencyAmount = json['currencyAmount'];
    currencySymbol = json['currencySymbol'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['amount'] = amount;
    _data['displayAmount'] = displayAmount;
    _data['currencyAmount'] = currencyAmount;
    _data['currencySymbol'] = currencySymbol;
    return _data;
  }
}

class GoogleReview {
  GoogleReview({
    required this.reviewPresent,
    required this.data,
  });
  late final bool reviewPresent;
  late final Data data;

  GoogleReview.fromJson(Map<String, dynamic> json){
    reviewPresent = json['reviewPresent'];
    data = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['reviewPresent'] = reviewPresent;
    _data['data'] = data.toJson();
    return _data;
  }
}

class PropertyAddress {
  PropertyAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.country,

  });
  late final String street;
  late final String city;
  late final String state;
  late final String country;



  PropertyAddress.fromJson(Map<String, dynamic> json){
    street = json['street'] ?? '';
    city = json['city'] ?? '';
    state = json['state']?? '';
    country = json['country'] ?? '';

  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['street'] = street;
    _data['city'] = city;
    _data['state'] = state;
    _data['country'] = country;

    return _data;
  }
}