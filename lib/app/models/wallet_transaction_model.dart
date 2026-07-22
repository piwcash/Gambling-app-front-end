class WalletTransactonModel {
  int? status;
  String? message;
  Data? data;

  WalletTransactonModel({this.status, this.message, this.data});

  WalletTransactonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? currentTokens;
  Transactions? transactions;

  Data({this.currentTokens, this.transactions});

  Data.fromJson(Map<String, dynamic> json) {
    currentTokens = json['current_tokens'];
    transactions = json['transactions'] != null
        ? Transactions.fromJson(json['transactions'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_tokens'] = this.currentTokens;
    if (this.transactions != null) {
      data['transactions'] = this.transactions!.toJson();
    }
    return data;
  }
}

class Transactions {
  int? currentPage;
  List<Datas>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Transactions({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  Transactions.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <Datas>[];
      json['data'].forEach((v) {
        data!.add(Datas.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = this.firstPageUrl;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    data['last_page_url'] = this.lastPageUrl;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = this.nextPageUrl;
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['prev_page_url'] = this.prevPageUrl;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}

class Datas {
  int? id;
  String? reference;
  int? userId;
  String? type;
  String? status;
  int? amountInCents;
  String? currency;
  int? tokenAmount;
  int? balanceBefore;
  int? balanceAfter;
  String? provider;
  String? providerTransactionId;
  dynamic failureReason;
  dynamic metadata;
  String? completedAt;
  String? createdAt;
  String? updatedAt;

  Datas({
    this.id,
    this.reference,
    this.userId,
    this.type,
    this.status,
    this.amountInCents,
    this.currency,
    this.tokenAmount,
    this.balanceBefore,
    this.balanceAfter,
    this.provider,
    this.providerTransactionId,
    this.failureReason,
    this.metadata,
    this.completedAt,
    this.createdAt,
    this.updatedAt,
  });

  Datas.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reference = json['reference'];
    userId = json['user_id'];
    type = json['type'];
    status = json['status'];
    amountInCents = json['amount_in_cents'];
    currency = json['currency'];
    tokenAmount = json['token_amount'];
    balanceBefore = json['balance_before'];
    balanceAfter = json['balance_after'];
    provider = json['provider'];
    providerTransactionId = json['provider_transaction_id'];
    failureReason = json['failure_reason'];
    metadata = json['metadata'];
    completedAt = json['completed_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['reference'] = this.reference;
    data['user_id'] = this.userId;
    data['type'] = this.type;
    data['status'] = this.status;
    data['amount_in_cents'] = this.amountInCents;
    data['currency'] = this.currency;
    data['token_amount'] = this.tokenAmount;
    data['balance_before'] = this.balanceBefore;
    data['balance_after'] = this.balanceAfter;
    data['provider'] = this.provider;
    data['provider_transaction_id'] = this.providerTransactionId;
    data['failure_reason'] = this.failureReason;
    data['metadata'] = this.metadata;
    data['completed_at'] = this.completedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Links {
  String? url;
  String? label;
  int? page;
  bool? active;

  Links({this.url, this.label, this.page, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    page = json['page'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = this.url;
    data['label'] = this.label;
    data['page'] = this.page;
    data['active'] = this.active;
    return data;
  }
}
