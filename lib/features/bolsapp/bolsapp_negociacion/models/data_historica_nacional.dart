class DataHistoryNacionalResponse {
  final bool valid;
  final List<DataHistoryNacional> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  DataHistoryNacionalResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory DataHistoryNacionalResponse.fromJson(Map<String, dynamic> json) =>
      DataHistoryNacionalResponse(
        valid: json["valid"],
        data: List<DataHistoryNacional>.from(json["data"].map((x) => DataHistoryNacional.fromJson(x))),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class DataHistoryNacional {
  final double open;
  final double close;
  final double high;
  final double low;
  final int volume;
  final DateTime timestamp;

  DataHistoryNacional({
    required this.open,
    required this.close,
    required this.high,
    required this.low,
    required this.volume,
    required this.timestamp,
  });

  factory DataHistoryNacional.fromJson(Map<String, dynamic> json) => DataHistoryNacional(
        open: json["open"]?.toDouble(),
        close: json["close"]?.toDouble(),
        high: json["high"]?.toDouble(),
        low: json["low"]?.toDouble(),
        volume: json["volume"],
        timestamp: DateTime.parse(json["timestamp"]),
      );

  Map<String, dynamic> toJson() => {
        "open": open,
        "close": close,
        "high": high,
        "low": low,
        "volume": volume,
        "timestamp": timestamp.toIso8601String(),
      };
}

class GraficoAreaData {
  final double value;
  final DateTime timestamp;

  GraficoAreaData({
    required this.value,
    required this.timestamp,
  });

  factory GraficoAreaData.fromJson(Map<String, dynamic> json) => GraficoAreaData(
        value: json["open"]?.toDouble(),
        timestamp: DateTime.parse(json["timestamp"]),
      );

  Map<String, dynamic> toJson() => {
        "open": value,
        "timestamp": timestamp.toIso8601String(),
      };
}

class GraficoVelaData {
  final double open;
  final double close;
  final double high;
  final double low;
  final DateTime timestamp;

  GraficoVelaData({
    required this.open,
    required this.close,
    required this.high,
    required this.low,
    required this.timestamp,
  });

  factory GraficoVelaData.fromJson(Map<String, dynamic> json) => GraficoVelaData(
        open: json["open"]?.toDouble(),
        close: json["close"]?.toDouble(),
        high: json["high"]?.toDouble(),
        low: json["low"]?.toDouble(),
        timestamp: json["timestamp"],
      );

  Map<String, dynamic> toJson() => {
        "open": open,
        "close": close,
        "high": high,
        "low": low,
        "timestamp": timestamp,
      };
}
