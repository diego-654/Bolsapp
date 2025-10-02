class ValoresNegociacionResponse {
    final List<ValorNegociacion> data;
    final bool succes;

    ValoresNegociacionResponse({
        required this.data,
        required this.succes,
    });

    factory ValoresNegociacionResponse.fromJson(Map<String, dynamic> json) => ValoresNegociacionResponse(
        data: List<ValorNegociacion>.from(json["data"].map((x) => ValorNegociacion.fromJson(x))),
        succes: json["succes"],
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "succes": succes,
    };
}

class ValorNegociacion {
    final String titulo;
    final String tipoMoneda;
    final String precioActual;
    final String precioMercado;
    final String codigoCalculo;
    final String tipoMercado;
    final String emisor;
    final String urlImage;

    ValorNegociacion({
        required this.titulo,
        required this.tipoMoneda,
        required this.precioActual,
        required this.precioMercado,
        required this.codigoCalculo,
        required this.tipoMercado,
        required this.emisor,
        required this.urlImage,
    });

    factory ValorNegociacion.fromJson(Map<String, dynamic> json) => ValorNegociacion(
        titulo: json["titulo"],
        tipoMoneda: json["tipoMoneda"],
        precioActual: json["precioActual"],
        precioMercado: json["precioMercado"],
        codigoCalculo: json["codigoCalculo"],
        tipoMercado: json["tipoMercado"],
        emisor: json["emisor"],
        urlImage: json["url_image"],
    );

    Map<String, dynamic> toJson() => {
        "titulo": titulo,
        "tipoMoneda": tipoMoneda,
        "precioActual": precioActual,
        "precioMercado": precioMercado,
        "codigoCalculo": codigoCalculo,
        "tipoMercado": tipoMercado,
        "emisor": emisor,
        "url_image": urlImage,
    };
}
