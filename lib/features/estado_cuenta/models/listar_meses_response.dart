class ListarMesesResponse {
  final int coderror;
  final bool success;
  final List<DataMes> data;

  ListarMesesResponse({
    required this.coderror,
    required this.success,
    required this.data,
  });

  factory ListarMesesResponse.fromJson(Map<String, dynamic> json) =>
      ListarMesesResponse(
        coderror: json["coderror"],
        success: json["success"],
        data: List<DataMes>.from(json["data"].map((x) => DataMes.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "coderror": coderror,
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class DataMes {
  final int year;
  final String nameMonth;
  final String codeMonth;

  DataMes({
    required this.year,
    required this.nameMonth,
    required this.codeMonth,
  });

  factory DataMes.fromJson(Map<String, dynamic> json) => DataMes(
        year: json["year"],
        nameMonth: json["name_month"],
        codeMonth: json["code_month"],
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "name_month": nameMonth,
        "code_month": codeMonth,
      };
}
