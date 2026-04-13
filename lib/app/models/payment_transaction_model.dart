class PaymentAndTransactionModel {
  int? status;
  String? message;
  int? totalRecords;
  Data? data;

  PaymentAndTransactionModel({
    this.status,
    this.message,
    this.totalRecords,
    this.data,
  });

  PaymentAndTransactionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    totalRecords = json['total_records'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    data['total_records'] = this.totalRecords;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? pending;
  int? inEscrow;
  int? released;
  List<Null>? allAgreements;

  Data({this.pending, this.inEscrow, this.released, this.allAgreements});

  Data.fromJson(Map<String, dynamic> json) {
    pending = json['pending'];
    inEscrow = json['in_escrow'];
    released = json['released'];
    if (json['all_agreements'] != null) {
      allAgreements = <Null>[];
      json['all_agreements'].forEach((v) {});
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pending'] = this.pending;
    data['in_escrow'] = this.inEscrow;
    data['released'] = this.released;
    if (this.allAgreements != null) {}
    return data;
  }
}
