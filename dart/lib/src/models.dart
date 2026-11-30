/// Response models for the Ticker Symbols API.

/// API Response wrapper.
class TickersymbolsResponse {
  final String status;
  final dynamic error;
  final TickersymbolsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TickersymbolsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TickersymbolsResponse.fromJson(Map<String, dynamic> json) => TickersymbolsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TickersymbolsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Ticker Symbols API.

class TickersymbolsData {
  String? symbol;
  dynamic search;
  num? count;
  List<TickersymbolsDataResultsItem>? results;

  TickersymbolsData({
    this.symbol,
    this.search,
    this.count,
    this.results,
  });

  factory TickersymbolsData.fromJson(Map<String, dynamic> json) => TickersymbolsData(
      symbol: json['symbol'],
      search: json['search'],
      count: json['count'],
      results: (json['results'] as List?)?.map((e) => TickersymbolsDataResultsItem.fromJson(e)).toList(),
    );
}

class TickersymbolsDataResultsItem {
  String? symbol;
  String? name;
  String? market;
  String? country;
  String? exchange;
  String? exchangeName;
  String? type;
  String? assetClass;
  String? figi;
  String? compositeFigi;
  String? shareClassFigi;
  String? cik;

  TickersymbolsDataResultsItem({
    this.symbol,
    this.name,
    this.market,
    this.country,
    this.exchange,
    this.exchangeName,
    this.type,
    this.assetClass,
    this.figi,
    this.compositeFigi,
    this.shareClassFigi,
    this.cik,
  });

  factory TickersymbolsDataResultsItem.fromJson(Map<String, dynamic> json) => TickersymbolsDataResultsItem(
      symbol: json['symbol'],
      name: json['name'],
      market: json['market'],
      country: json['country'],
      exchange: json['exchange'],
      exchangeName: json['exchangeName'],
      type: json['type'],
      assetClass: json['assetClass'],
      figi: json['figi'],
      compositeFigi: json['compositeFigi'],
      shareClassFigi: json['shareClassFigi'],
      cik: json['cik'],
    );
}

class TickersymbolsRequest {
  String symbol;
  String? market;
  String? assetClass;

  TickersymbolsRequest({
    required this.symbol,
    this.market,
    this.assetClass,
  });

  Map<String, dynamic> toJson() => {
      'symbol': symbol,
      if (market != null) 'market': market,
      if (assetClass != null) 'assetClass': assetClass,
    };
}
