class ComisionBvlResponse {
  final bool valid;
  final List<InfoComisionBvl> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  ComisionBvlResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory ComisionBvlResponse.fromJson(Map<String, dynamic> json) =>
      ComisionBvlResponse(
        valid: json["valid"],
        data: List<InfoComisionBvl>.from(
            json["data"].map((x) => InfoComisionBvl.fromJson(x))),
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

class InfoComisionBvl {
  final String idparam;
  final String value;
  final String description;
  final dynamic dateupdate;
  final dynamic userUpdate;

  InfoComisionBvl({
    required this.idparam,
    required this.value,
    required this.description,
    required this.dateupdate,
    required this.userUpdate,
  });

  factory InfoComisionBvl.fromJson(Map<String, dynamic> json) =>
      InfoComisionBvl(
        idparam: json["idparam"],
        value: json["value"],
        description: json["description"],
        dateupdate: json["dateupdate"],
        userUpdate: json["userUpdate"],
      );

  Map<String, dynamic> toJson() => {
        "idparam": idparam,
        "value": value,
        "description": description,
        "dateupdate": dateupdate,
        "userUpdate": userUpdate,
      };
}
