/// userId : 1
/// id : 1
/// title : "sunt aut facere repellat provident occaecati excepturi optio reprehenderit"
/// body : "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"

class TransactionListResponseModel {
  TransactionListResponseModel({
      this.userId, 
      this.reference,
      this.merchantName,
      this.body,});

  TransactionListResponseModel.fromJson(dynamic json) {
    userId = json['userId'];
    reference = json['id'];
    merchantName = json['title'];
    body = json['body'];
  }
  num? userId;
  num? reference;
  String? merchantName;
  String? body;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = userId;
    map['id'] = reference;
    map['title'] = merchantName;
    map['body'] = body;
    return map;
  }
}