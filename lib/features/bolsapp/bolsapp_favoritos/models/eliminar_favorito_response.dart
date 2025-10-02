class EliminarFavoritoResponse {
  final bool valid;
  final dynamic data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  EliminarFavoritoResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory EliminarFavoritoResponse.fromJson(Map<String, dynamic> json) =>
      EliminarFavoritoResponse(
        valid: json["valid"],
        data: json["data"],
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": data,
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}
