class IndicadorValorInternacionalResponse {
  final bool valid;
  final List<IndicadorValorInternacional> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  IndicadorValorInternacionalResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory IndicadorValorInternacionalResponse.fromJson(Map<String, dynamic> json) =>
      IndicadorValorInternacionalResponse(
        valid: json["valid"],
        data: List<IndicadorValorInternacional>.from(
            json["data"].map((x) => IndicadorValorInternacional.fromJson(x))),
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

class IndicadorValorInternacional {
  final String desValor;
  final String? mercado;
  final String desMercado;
  final String valor;
  final double cierreAnterior;
  final String horaOperacion;
  final int montoNegociado;
  final int compraNegociada;
  final int ventaNegociada;
  final double porcentaje;
  final double precioApertura;
  final double precioMaximo;
  final double precioMinimo;
  final String razonSocial;
  final double valor1;
  final double valorAsk;
  final double valorBid;
  final String isin;
  final String abrev;
  final String moneda;
  final dynamic desMoneda;
  final dynamic codMercado;
  final dynamic nomMercado;
  final double cotiza;
  final double demanda;
  final double oferta;
  final double variacion;
  final String horaUltimo;
  final String fecUltimo;
  final double variacionPorc;
  final int numOrdCompra;
  final int numOrdVenta;
  final int precUltimo;
  final double precMaximo;
  final double precMinimo;
  final double precApertura;
  final double precAnterior;
  final int volDemanda;
  final int volOferta;
  final int volSesion;
  final double cblimitdowNMdentrypx;
  final double cblimituPMdentrypx;

  IndicadorValorInternacional({
    required this.desValor,
    required this.mercado,
    required this.desMercado,
    required this.valor,
    required this.cierreAnterior,
    required this.horaOperacion,
    required this.montoNegociado,
    required this.compraNegociada,
    required this.ventaNegociada,
    required this.porcentaje,
    required this.precioApertura,
    required this.precioMaximo,
    required this.precioMinimo,
    required this.razonSocial,
    required this.valor1,
    required this.valorAsk,
    required this.valorBid,
    required this.isin,
    required this.abrev,
    required this.moneda,
    required this.desMoneda,
    required this.codMercado,
    required this.nomMercado,
    required this.cotiza,
    required this.demanda,
    required this.oferta,
    required this.variacion,
    required this.horaUltimo,
    required this.fecUltimo,
    required this.variacionPorc,
    required this.numOrdCompra,
    required this.numOrdVenta,
    required this.precUltimo,
    required this.precMaximo,
    required this.precMinimo,
    required this.precApertura,
    required this.precAnterior,
    required this.volDemanda,
    required this.volOferta,
    required this.volSesion,
    required this.cblimitdowNMdentrypx,
    required this.cblimituPMdentrypx,
  });

  factory IndicadorValorInternacional.fromJson(Map<String, dynamic> json) =>
      IndicadorValorInternacional(
        desValor: json["desValor"],
        mercado: json["mercado"],
        desMercado: json["desMercado"],
        valor: json["valor"],
        cierreAnterior: json["cierreAnterior"]?.toDouble(),
        horaOperacion: json["horaOperacion"],
        montoNegociado: json["montoNegociado"],
        compraNegociada: json["compraNegociada"],
        ventaNegociada: json["ventaNegociada"],
        porcentaje: json["porcentaje"]?.toDouble(),
        precioApertura: json["precioApertura"]?.toDouble(),
        precioMaximo: json["precioMaximo"]?.toDouble(),
        precioMinimo: json["precioMinimo"]?.toDouble(),
        razonSocial: json["razonSocial"],
        valor1: json["valor1"]?.toDouble(),
        valorAsk: json["valorAsk"]?.toDouble(),
        valorBid: json["valorBid"]?.toDouble(),
        isin: json["isin"],
        abrev: json["abrev"],
        moneda: json["moneda"],
        desMoneda: json["desMoneda"],
        codMercado: json["codMercado"],
        nomMercado: json["nomMercado"],
        cotiza: json["cotiza"]?.toDouble(),
        demanda: json["demanda"]?.toDouble(),
        oferta: json["oferta"]?.toDouble(),
        variacion: json["variacion"]?.toDouble(),
        horaUltimo: json["horaUltimo"],
        fecUltimo: json["fecUltimo"],
        variacionPorc: json["variacionPorc"]?.toDouble(),
        numOrdCompra: json["numOrdCompra"],
        numOrdVenta: json["numOrdVenta"],
        precUltimo: json["precUltimo"],
        precMaximo: json["precMaximo"]?.toDouble(),
        precMinimo: json["precMinimo"]?.toDouble(),
        precApertura: json["precApertura"]?.toDouble(),
        precAnterior: json["precAnterior"]?.toDouble(),
        volDemanda: json["volDemanda"],
        volOferta: json["volOferta"],
        volSesion: json["volSesion"],
        cblimitdowNMdentrypx: json["cblimitdowN_MDENTRYPX"]?.toDouble(),
        cblimituPMdentrypx: json["cblimituP_MDENTRYPX"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "desValor": desValor,
        "mercado": mercado,
        "desMercado": desMercado,
        "valor": valor,
        "cierreAnterior": cierreAnterior,
        "horaOperacion": horaOperacion,
        "montoNegociado": montoNegociado,
        "compraNegociada": compraNegociada,
        "ventaNegociada": ventaNegociada,
        "porcentaje": porcentaje,
        "precioApertura": precioApertura,
        "precioMaximo": precioMaximo,
        "precioMinimo": precioMinimo,
        "razonSocial": razonSocial,
        "valor1": valor1,
        "valorAsk": valorAsk,
        "valorBid": valorBid,
        "isin": isin,
        "abrev": abrev,
        "moneda": moneda,
        "desMoneda": desMoneda,
        "codMercado": codMercado,
        "nomMercado": nomMercado,
        "cotiza": cotiza,
        "demanda": demanda,
        "oferta": oferta,
        "variacion": variacion,
        "horaUltimo": horaUltimo,
        "fecUltimo": fecUltimo,
        "variacionPorc": variacionPorc,
        "numOrdCompra": numOrdCompra,
        "numOrdVenta": numOrdVenta,
        "precUltimo": precUltimo,
        "precMaximo": precMaximo,
        "precMinimo": precMinimo,
        "precApertura": precApertura,
        "precAnterior": precAnterior,
        "volDemanda": volDemanda,
        "volOferta": volOferta,
        "volSesion": volSesion,
        "cblimitdowN_MDENTRYPX": cblimitdowNMdentrypx,
        "cblimituP_MDENTRYPX": cblimituPMdentrypx,
      };
}
