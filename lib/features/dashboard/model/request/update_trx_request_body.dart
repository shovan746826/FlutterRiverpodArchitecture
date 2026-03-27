/// tnx_id : 123
/// action : "Approved"

class UpdateTrxRequestBody {
  UpdateTrxRequestBody({
      this.tnxId, 
      this.action,});

  UpdateTrxRequestBody.fromJson(dynamic json) {
    tnxId = json['tnx_id'];
    action = json['action'];
  }
  num? tnxId;
  String? action;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tnx_id'] = tnxId;
    map['action'] = action;
    return map;
  }

}
