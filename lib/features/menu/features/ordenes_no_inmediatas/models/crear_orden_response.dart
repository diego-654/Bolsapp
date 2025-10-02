class CrearOrdenResponse {
    final bool status;
    final String message;
    final Data data;

    CrearOrdenResponse({
        required this.status,
        required this.message,
        required this.data,
    });

    factory CrearOrdenResponse.fromJson(Map<String, dynamic> json) => CrearOrdenResponse(
        status: json["status"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data.toJson(),
    };
}

class Data {
    final int? id;
    final String? msg;
    final String? success;

    Data({
        this.id,
        this.msg,
        this.success,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        msg: json["msg"],
        success: json["success"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "msg": msg,
        "success": success,
    };
}

