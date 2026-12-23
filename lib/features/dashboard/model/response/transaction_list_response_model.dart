enum TransactionStatus {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected');

  const TransactionStatus(this.apiValue);

  final String apiValue;
  String get label => apiValue.toUpperCase();

  static TransactionStatus? fromApi(dynamic value) {
    for (final status in values) {
      if (status.apiValue.toLowerCase() == value?.toString().toLowerCase()) {
        return status;
      }
    }
    return null;
  }
}

class TransactionListResponseModel {
  const TransactionListResponseModel({
    this.userId,
    this.reference,
    this.merchantName,
    this.body,
    this.amount,
    this.status,
  });

  factory TransactionListResponseModel.fromJson(dynamic json) {
    return TransactionListResponseModel(
      userId: json['userId'],
      reference: json['id'],
      merchantName: json['title'],
      body: json['body'],
      amount: json['amount'],
      status: TransactionStatus.fromApi(json['status']),
    );
  }

  final num? userId;
  final num? reference;
  final String? merchantName;
  final String? body;

  /// Null when the API does not send it; the demo API does not.
  final num? amount;
  final TransactionStatus? status;

  TransactionListResponseModel copyWith({TransactionStatus? status}) {
    return TransactionListResponseModel(
      userId: userId,
      reference: reference,
      merchantName: merchantName,
      body: body,
      amount: amount,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': reference,
    'title': merchantName,
    'body': body,
    'amount': amount,
    'status': status?.apiValue,
  };
}
