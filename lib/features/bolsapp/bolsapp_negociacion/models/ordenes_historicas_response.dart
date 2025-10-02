class OrdenesHistoricasResponse {
  final String codigo;
  final List<OrdenHistorica> objeto;
  final String mensaje;

  OrdenesHistoricasResponse({
    required this.codigo,
    required this.objeto,
    required this.mensaje,
  });

  factory OrdenesHistoricasResponse.fromJson(Map<String, dynamic> json) =>
      OrdenesHistoricasResponse(
        codigo: json["codigo"],
        objeto: List<OrdenHistorica>.from(
            json["objeto"].map((x) => OrdenHistorica.fromJson(x))),
        mensaje: json["mensaje"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "objeto": List<dynamic>.from(objeto.map((x) => x.toJson())),
        "mensaje": mensaje,
      };
}

class OrdenHistorica {
  final String nord11;
  final String ccli11;
  final String mercado;
  final String cv;
  final String femi;
  final String fvto;
  final String nemonico;
  final String ctit11;
  final String tope11;
  final String sice11;
  final String vmax11;
  final String cres11;
  final String text11;
  final String ctia11;
  final String npreord;
  final String estpreord;
  final String norda;
  final String nope11;
  final String cantope;
  final String preciope;
  final String broker;
  final String tipomercado;
  final String clorid;
  final dynamic timeinforce;
  final dynamic stoppx;
  final dynamic maxfloor;
  final dynamic dateupdate;
  final dynamic status;
  final dynamic lastqty;

  OrdenHistorica({
    required this.nord11,
    required this.ccli11,
    required this.mercado,
    required this.cv,
    required this.femi,
    required this.fvto,
    required this.nemonico,
    required this.ctit11,
    required this.tope11,
    required this.sice11,
    required this.vmax11,
    required this.cres11,
    required this.text11,
    required this.ctia11,
    required this.npreord,
    required this.estpreord,
    required this.norda,
    required this.nope11,
    required this.cantope,
    required this.preciope,
    required this.broker,
    required this.tipomercado,
    required this.clorid,
    required this.timeinforce,
    required this.stoppx,
    required this.maxfloor,
    required this.dateupdate,
    required this.status,
    required this.lastqty,
  });

  factory OrdenHistorica.fromJson(Map<String, dynamic> json) => OrdenHistorica(
        nord11: json["nord11"],
        ccli11: json["ccli11"],
        mercado: json["mercado"],
        cv: json["cv"],
        femi: json["femi"],
        fvto: json["fvto"],
        nemonico: json["nemonico"],
        ctit11: json["ctit11"],
        tope11: json["tope11"],
        sice11: json["sice11"],
        vmax11: json["vmax11"],
        cres11: json["cres11"],
        text11: json["text11"],
        ctia11: json["ctia11"],
        npreord: json["npreord"],
        estpreord: json["estpreord"],
        norda: json["norda"],
        nope11: json["nope11"],
        cantope: json["cantope"],
        preciope: json["preciope"],
        broker: json["broker"],
        tipomercado: json["tipomercado"],
        clorid: json["clorid"],
        timeinforce: json["timeinforce"],
        stoppx: json["stoppx"],
        maxfloor: json["maxfloor"],
        dateupdate: json["dateupdate"],
        status: json["status"],
        lastqty: json["lastqty"],
      );

  Map<String, dynamic> toJson() => {
        "nord11": nord11,
        "ccli11": ccli11,
        "mercado": mercado,
        "cv": cv,
        "femi": femi,
        "fvto": fvto,
        "nemonico": nemonico,
        "ctit11": ctit11,
        "tope11": tope11,
        "sice11": sice11,
        "vmax11": vmax11,
        "cres11": cres11,
        "text11": text11,
        "ctia11": ctia11,
        "npreord": npreord,
        "estpreord": estpreord,
        "norda": norda,
        "nope11": nope11,
        "cantope": cantope,
        "preciope": preciope,
        "broker": broker,
        "tipomercado": tipomercado,
        "clorid": clorid,
        "timeinforce": timeinforce,
        "stoppx": stoppx,
        "maxfloor": maxfloor,
        "dateupdate": dateupdate,
        "status": status,
        "lastqty": lastqty,
      };
}
