class AccionesResponse {
  final int coderror;
  final bool success;
  final String? msg;
  final AccionData? data;

  AccionesResponse({
    required this.coderror,
    required this.success,
    this.msg,
    this.data,
  });

  factory AccionesResponse.fromJson(Map<String, dynamic> json) =>
      AccionesResponse(
        coderror: json["coderror"],
        success: json["success"],
        msg: json["msg"],
        data: json["data"] == null ? null : AccionData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "coderror": coderror,
        "success": success,
        "msg": msg,
        "data": data?.toJson(),
      };
}

class AccionData {
  final List<Accion> acciones;
  final String codCliente;
  final String sumaTotalValorMercadoSoles;
  final String sumaTotalValorMercadoDolares;

  AccionData({
    required this.acciones,
    required this.codCliente,
    required this.sumaTotalValorMercadoSoles,
    required this.sumaTotalValorMercadoDolares,
  });

  factory AccionData.fromJson(Map<String, dynamic> json) => AccionData(
        acciones:
            List<Accion>.from(json["acciones"].map((x) => Accion.fromJson(x))),
        codCliente: json["cod_cliente"],
        sumaTotalValorMercadoSoles: json["sumaTotalValorMercadoSoles"],
        sumaTotalValorMercadoDolares: json["sumaTotalValorMercadoDolares"],
      );

  Map<String, dynamic> toJson() => {
        "acciones": List<dynamic>.from(acciones.map((x) => x.toJson())),
        "cod_cliente": codCliente,
        "sumaTotalValorMercadoSoles": sumaTotalValorMercadoSoles,
        "sumaTotalValorMercadoDolares": sumaTotalValorMercadoDolares,
      };
}

class Accion {
  final String cantidadAcciones;
  final double costoPromedio;
  final String titulo;
  final String moneda;
  final double ultimaCotizacion;
  final double porcentajeUtilidad;
  final String codigoCliente;
  final String codigoMoneda;
  final String valorMercado;
  final String emisor;
  final String custodia;
  final String valorInversion;

  Accion({
    required this.cantidadAcciones,
    required this.costoPromedio,
    required this.titulo,
    required this.moneda,
    required this.ultimaCotizacion,
    required this.porcentajeUtilidad,
    required this.codigoCliente,
    required this.codigoMoneda,
    required this.valorMercado,
    required this.emisor,
    required this.custodia,
    required this.valorInversion,
  });

  factory Accion.fromJson(Map<String, dynamic> json) => Accion(
        cantidadAcciones: json["cantidad_acciones"],
        costoPromedio: json["costo_promedio"]?.toDouble(),
        titulo: json["titulo"],
        moneda: json["moneda"],
        ultimaCotizacion: json["ultima_cotizacion"]?.toDouble(),
        porcentajeUtilidad: json["porcentaje_utilidad"]?.toDouble(),
        codigoCliente: json["codigo_cliente"],
        codigoMoneda: json["codigo_moneda"],
        valorMercado: json["valor_mercado"],
        emisor: json["emisor"],
        custodia: json["custodia"],
        valorInversion: json["valor_inversion"],
      );

  Map<String, dynamic> toJson() => {
        "cantidad_acciones": cantidadAcciones,
        "costo_promedio": costoPromedio,
        "titulo": titulo,
        "moneda": moneda,
        "ultima_cotizacion": ultimaCotizacion,
        "porcentaje_utilidad": porcentajeUtilidad,
        "codigo_cliente": codigoCliente,
        "codigo_moneda": codigoMoneda,
        "valor_mercado": valorMercado,
        "emisor": emisor,
        "custodia": custodia,
        "valor_inversion": valorInversion,
      };
}
