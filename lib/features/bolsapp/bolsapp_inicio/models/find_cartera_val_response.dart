class FindCarteraValResponse {
  final String codigo;
  final List<ValorCartera> objeto;
  final String mensaje;

  FindCarteraValResponse({
    required this.codigo,
    required this.objeto,
    required this.mensaje,
  });

  factory FindCarteraValResponse.fromJson(Map<String, dynamic> json) =>
      FindCarteraValResponse(
        codigo: json["codigo"],
        objeto: List<ValorCartera>.from(
            json["objeto"].map((x) => ValorCartera.fromJson(x))),
        mensaje: json["mensaje"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "objeto": List<dynamic>.from(objeto.map((x) => x.toJson())),
        "mensaje": mensaje,
      };
}

class ValorCartera {
  final String ccli09;
  final String titulo;
  final String codMoneda;
  final String monedaAccion;
  final String precioMercado;
  final String costoReal;
  final String utilidad;
  final String cantAcciones;
  final String accionesxprecioMercado;
  final String accionesxprecioSoles;
  final String accionesxprecioDolares;
  final String cantDisponible;
  final String broker;
  final String nemonicoPrincipal;
  final int cantDispTotal;
  final double sumaCarteraSoles;
  final double sumaTotalDolares;
  final double porcentaje;

  ValorCartera({
    required this.ccli09,
    required this.titulo,
    required this.codMoneda,
    required this.monedaAccion,
    required this.precioMercado,
    required this.costoReal,
    required this.utilidad,
    required this.cantAcciones,
    required this.accionesxprecioMercado,
    required this.accionesxprecioSoles,
    required this.accionesxprecioDolares,
    required this.cantDisponible,
    required this.broker,
    required this.nemonicoPrincipal,
    required this.cantDispTotal,
    required this.sumaCarteraSoles,
    required this.sumaTotalDolares,
    required this.porcentaje,
  });

  factory ValorCartera.fromJson(Map<String, dynamic> json) => ValorCartera(
        ccli09: json["ccli09"],
        titulo: json["titulo"],
        codMoneda: json["cod_moneda"],
        monedaAccion: json["moneda_accion"],
        precioMercado: json["precio_mercado"],
        costoReal: json["costo_real"],
        utilidad: json["utilidad"],
        cantAcciones: json["cant_acciones"],
        accionesxprecioMercado: json["accionesxprecio_mercado"],
        accionesxprecioSoles: json["accionesxprecio_soles"],
        accionesxprecioDolares: json["accionesxprecio_dolares"],
        cantDisponible: json["cant_disponible"],
        broker: json["broker"],
        nemonicoPrincipal: json["nemonico_principal"],
        cantDispTotal: json["cant_disp_total"],
        sumaCarteraSoles: json["sumaCarteraSoles"]?.toDouble(),
        sumaTotalDolares: json["sumaTotalDolares"]?.toDouble(),
        porcentaje: json["porcentaje"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "ccli09": ccli09,
        "titulo": titulo,
        "cod_moneda": codMoneda,
        "moneda_accion": monedaAccion,
        "precio_mercado": precioMercado,
        "costo_real": costoReal,
        "utilidad": utilidad,
        "cant_acciones": cantAcciones,
        "accionesxprecio_mercado": accionesxprecioMercado,
        "accionesxprecio_soles": accionesxprecioSoles,
        "accionesxprecio_dolares": accionesxprecioDolares,
        "cant_disponible": cantDisponible,
        "broker": broker,
        "nemonico_principal": nemonicoPrincipal,
        "cant_disp_total": cantDispTotal,
        "sumaCarteraSoles": sumaCarteraSoles,
        "sumaTotalDolares": sumaTotalDolares,
        "porcentaje": porcentaje,
      };
}
