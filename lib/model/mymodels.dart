// ignore_for_file: unnecessary_this

class Tweet {
  String? content;
  User? tweetUser;
  List<ImageUrl>? imageUrl;
  List<Comments>? comments = [];

  Tweet({this.content, this.tweetUser, this.imageUrl, this.comments});

  Tweet.fromJson(Map<String, dynamic> json) {
    content = json['content'] ?? '';
    tweetUser = json['sender']  !=null ? User.fromJson(json['sender']) : null;
   // data = List.from(json['data']).map((e)=>Data.fromJson(e)).toList();
    imageUrl = json['images'] !=null ? List.from(json['images']).map((e) => ImageUrl.fromJson(e)).toList(): [];
    imageUrl =  json['images'] !=null ?
        json['images'].forEach((value){
      imageUrl?.add(ImageUrl.fromJson(value));
    }): [];
    imageUrl = json['imageUrl'] !=null?
    List.from(json['imageUrl']).map((e)=> ImageUrl.fromJson(e)).toList():[];
    //corrected lines
    // if (json['images'] != null) {
    //   json['images'].forEach((value) {
    //     imageUrl.add(ImageUrl.fromJson(value));
    //   });
    // }
    comments = json['comments'].forEach((v){
      comments?.add(Comments.fromJson(v));
    });
    comments = List.from(json['comments']).map((e)=> Comments.fromJson(e)).toList();
  //comments.map((e)=> Comments.fromJson(e)).toList(): [];
  //   var x = comments != null
  //       ? comments!.map((e) => Comments.fromJson(e)).toList()
  //       : [];
    //map one list to another list

   var x = imageUrl!.map((e) => comments!);
    {
    print ("same text");
    print(x);
    }
    // comments =   json[ 'comments'] !=null ?
    //   json[ 'comments'].foreach((value) {
    //     comments?.add(Comments.fromJson(value));
    //   }): [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['content'] = this.content;
    data['sender'] = this.content;
    data['images'] = this.content;
    data['comments'] = this.content;
    return data;
  }
}

class ImageUrl{
  String? urlValue;
  ImageUrl(this.urlValue);

  ImageUrl.fromJson(Map<String,dynamic> json)
  {
    urlValue = json['url'] ?? '';
  }
}
//
// class CommentsData{
//   String? content;
//   User? commentUserData;
//
//   CommentsData(this.content, this.commentUserData);
//
//   CommentsData.fromJson(Map<String,dynamic> json)
//   {
//     content = json['content'];
//     commentUserData = json['sender'];
//   }
// }


class User {
  String? nick;
  String? username;
  String? avatar;
  String? profile;

  User({this.nick, this.username, this.avatar, this.profile});

  User.fromJson(Map<String, dynamic> json) {
    nick = json['nick'] ?? '';
    username = json['username'] ?? "";
    avatar = json['avatar'] ?? '';
    profile = json['profile-image'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nick'] = this.nick;
    data['username'] = this.username;
    data['avatar'] = this.avatar;
    data['profile'] = this.profile;
    return data;
  }
}

class Images {
  String? url;

  Images({this.url});

  Images.fromJson(Map<String, dynamic> json) {
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = this.url;
    return data;
  }
}

class Comments {
  String? content;
  User? sender;

  Comments({this.content, this.sender});

  Comments.fromJson(Map<String, dynamic> json) {
    content = json['content'] ?? '';
    sender = json['sender'] != null ? User.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['content'] = this.content;
    if (this.sender != null) {
      data['sender'] = this.sender!.toJson();
    }
    return data;
  }
}
