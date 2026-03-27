/// tnx_id : 123
/// action : "Approved"
/// id : 101

class UpdateTexResponseModel {
  UpdateTexResponseModel({
      this.tnxId, 
      this.action, 
      this.id,});

  UpdateTexResponseModel.fromJson(dynamic json) {
    tnxId = json['tnx_id'];
    action = json['action'];
    id = json['id'];
  }
  num? tnxId;
  String? action;
  num? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tnx_id'] = tnxId;
    map['action'] = action;
    map['id'] = id;
    return map;
  }
}