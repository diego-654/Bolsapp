class ListadoValoresInternacionalResponse {
    final List<ValorInternacional> data;
    final int totalPages;
    final int totalValores;

    ListadoValoresInternacionalResponse({
        required this.data,
        required this.totalPages,
        required this.totalValores,
    });

    factory ListadoValoresInternacionalResponse.fromJson(Map<String, dynamic> json) => ListadoValoresInternacionalResponse(
        data: List<ValorInternacional>.from(json["data"].map((x) => ValorInternacional.fromJson(x))),
        totalPages: json["totalPages"],
        totalValores: json["totalValores"],
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "totalPages": totalPages,
        "totalValores": totalValores,
    };
}

class ValorInternacional {
    final String symbol01;
    final String name01;
    final String status01;
    final String isin01;
    final double price01;

    ValorInternacional({
        required this.symbol01,
        required this.name01,
        required this.status01,
        required this.isin01,
        required this.price01,
    });

    factory ValorInternacional.fromJson(Map<String, dynamic> json) => ValorInternacional(
        symbol01: json["symbol01"],
        name01: json["name01"],
        status01: json["status01"],
        isin01: json["isin01"],
        price01: json["price01"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "symbol01": symbol01,
        "name01": name01,
        "status01": status01,
        "isin01": isin01,
        "price01": price01,
    };
}

class ValorInternacionalDetails {
    final double c;
    final double? d;
    final double? dp;
    final double h;
    final double l;
    final double o;
    final double pc;
    final int t;

    ValorInternacionalDetails({
        required this.c,
        required this.d,
        required this.dp,
        required this.h,
        required this.l,
        required this.o,
        required this.pc,
        required this.t,
    });

    factory ValorInternacionalDetails.fromJson(Map<String, dynamic> json) => ValorInternacionalDetails(
        c: json["c"]?.toDouble(),
        d: json["d"]?.toDouble(),
        dp: json["dp"]?.toDouble(),
        h: json["h"]?.toDouble(),
        l: json["l"]?.toDouble(),
        o: json["o"]?.toDouble(),
        pc: json["pc"]?.toDouble(),
        t: json["t"],
    );

    Map<String, dynamic> toJson() => {
        "c": c,
        "d": d,
        "dp": dp,
        "h": h,
        "l": l,
        "o": o,
        "pc": pc,
        "t": t,
    };
}
