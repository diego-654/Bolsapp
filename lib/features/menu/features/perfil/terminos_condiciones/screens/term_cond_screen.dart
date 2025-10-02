import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/terminos_condiciones/widgets/term_desplegable.dart';

class TermCondScreen extends ConsumerStatefulWidget {
  const TermCondScreen({super.key});

  @override
  TermCondScreenState createState() => TermCondScreenState();
}

class TermCondScreenState extends ConsumerState<TermCondScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
        },
        text: 'Terminos y condiciones',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 24,
                bottom: 40 + screen.padding.bottom,
              ),
              child: Column(
                children: [
                  SizedBox(
                    child: Text(
                      'Los presentes términos y T&C (en adelante, las “T&C”) regulan el uso de los servicios ofrecidos por GRUPO CORIL SOCIEDAD AGENTE DE BOLSA S.A. (en adelante el “CORIL SAB”) con RUC N° 20379902996, con domicilio en Calle Monte Rosa 256 Piso 12, Santiago de Surco, Provincia y Departamento de Lima, a través de la aplicación móvil denominada Coril Sociedad Agente de Bolsa APP (en adelante, la “APLICACIÓN”).',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 28,
                  ),
                  const TermDesplegable(
                    tituloTexto: '1. Antecedentes',
                    textoContenido:
                        'CORIL SAB es una Sociedad Agente de Bolsa debidamente autorizada por la SMV para realizar actividades de intermediación de valores en los diferentes mercados de negociación de conformidad con lo establecido por la Ley de Mercado de Valores, aprobada por el Decreto Legislativo N° 861 y sus modificatorias, y demás normas complementarias y reglamentarias.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '2. Condiciones Generales',
                    textoContenido:
                        'CORIL SAB ha desarrollado la APLICACIÓN con la finalidad de permitir a sus clientes el acceso a información sobre sus operaciones, movimientos e inversiones utilizando una conexión de Internet. El CLIENTE se encuentra limitado al uso del servicio exclusivamente conforme lo estipula las T&C, para la realización de consultas de información respecto de valores de negociación y tenencias de valores. En el caso de clientes nuevos, y el primer uso de la APLICACIÓN en su dispositivo celular, se solicitará un cambio de la clave de acceso, el cual será validado a través de un token. Por otro lado, en el caso de clientes ya registrados, se requerirá ingresar el token y la clave de acceso, para lo cual se solicitarán los datos de identificación del titular de una cuenta del cliente. Dicha información es estrictamente confidencial, reservada y exclusiva. El uso de la APLICACIÓN atribuye inmediatamente la condición de usuario de la APLICACIÓN (en adelante, el “Usuario”), lo cual implica la aceptación sin reservas de todas las disposiciones contenidas en los presentes T&C, así como en cualquier otro aviso legal o condiciones que las sustituyan, complementen y/o modifiquen que puedan encontrarse en la APLICACIÓN. CORIL SAB se reserva el derecho de ampliar o restringir las funcionalidades de la APLICACIÓN. En ese sentido, puede actualizar, mejorar o reemplazar algunas características, funcionalidades o atribuciones de los servicios ofrecidos por la APLICACIÓN. Asimismo, CORIL SAB podrá modificar los T&C completa o parcialmente, siendo efectivas estas modificaciones desde su publicación en la APLICACIÓN.\nLos programas y componentes que permiten el funcionamiento de la APLICACIÓN pertenecen exclusivamente a CORIL SAB, de conformidad con las leyes de propiedad intelectual e industrial vigentes.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '3. Privacidad',
                    textoContenido:
                        'CORIL SAB reconoce que la privacidad de la información personal de los clientes es importante. En ese sentido, para el efectivo desarrollo de determinadas funcionalidades de la APLICACIÓN, se podrá acceder al modelo y marca del dispositivo móvil, la lectura de contactos, al estado del teléfono, incluyendo el número de teléfono del dispositivo, información de la red celular, entre otros.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '4. Capacidad para contratar al cliente',
                    textoContenido:
                        'El Usuario declara lo siguiente: i) Hará uso de la APLICACIÓN con las cuentas y/o productos bajo su titularidad y, en el caso de cotitularidad, garantiza que el uso de la información sobre sus operaciones, movimientos e inversiones están debidamente autorizadas por cada uno de los titulares. ii)\tReconoce que, si emplea la APLICACIÓN a través de representantes legales o delegados por una empresa, CORIL SAB no es responsable por el uso por personas que no tengan la debida representación o, aun teniéndola, ésta no sea suficiente y/o legítima y/o sean utilizadas en exceso a las facultades efectivamente otorgadas. iii)\tConoce su obligación de mantener en absoluta reserva las credenciales de acceso a la APLICACIÓN, las cuales son de su uso exclusivo y confidencial, así como su obligación de cambiarlas con una frecuencia razonable por razones de seguridad.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '5. Usos Prohibidos',
                    textoContenido:
                        'El Servicio está dirigido únicamente a clientes de CORIL SAB, lo cual incluye la reproducción total o parcial del software exclusivamente mediante su utilización, descarga, ejecución y exhibición en un dispositivo; por lo que está expresamente prohibido y restringido su uso y su empleo para cualquier otro fin. La omisión de esta prohibición será considerada como acto de piratería de software que infringe las leyes de propiedad intelectual e industrial. De esta forma, CORIL SAB podrá exigir responsabilidad por el incumplimiento de esta condición conforme a la normativa vigente. Asimismo, queda expresamente prohibida la manipulación del Software, total o parcial, por parte del Usuario o de terceros,. El Usuario asumirá completamente la responsabilidad que pudiera emanar de la realización de estos usos prohibidos y mantendrá indemne a CORIL SAB en cualquier procedimiento o proceso que derive de estos.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '6. Tratamiento de Datos Personales',
                    textoContenido:
                        'CORIL SAB garantiza la absoluta confidencialidad de los datos personales del Usuario, conforme a lo establecido en la Ley de Protección de Datos Personales - Ley N° 29733, su Reglamento aprobado por el Decreto Supremo N° 003-2013-JUS (“las normas de protección de datos personales”) y sus modificatorias. Los datos personales incluyen la información que se haya proporcionado y aquellos datos personales a los que se pueda acceder, de forma física, oral o electrónica, a través de fuentes accesibles al público o de terceros. El Usuario autoriza a CORIL SAB para usar los datos personales del Usuario, con la finalidad de ejecutar la relación contractual que mantienen. Asimismo, CORIL SAB se encuentran autorizada a facilitar la información a organismos de la Administración Pública y autoridades competentes si es requerido de hacerlo en virtud de obligaciones establecidas en ley nacional o internacional o en caso se deba también proporcionar su información personal a las referidas entidades con objeto del desarrollo de un proceso legal, judicial y/o administrativo, conforme a ley.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '7. Vigencia de las estipulaciones',
                    textoContenido:
                        'En caso de que cualquier disposición contenida en las presentes condiciones sea declarada nula, anulable o inaplicable, las demás disposiciones de los presentes T&C permanecerán en vigor y continuarán vinculando a las partes.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '8. Notificaciones',
                    textoContenido:
                        'Todas las notificaciones por parte del CORIL SAB al Usuario se considerarán eficaces si se efectúan de las siguiente manera: Correo electrónico a la dirección que el Usuario haya proporcionado a CORIL SAB.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '9. Desvinculación de este Servicio',
                    textoContenido:
                        'El Usuario podrá en cualquier momento desinstalar la APLICACIÓN si lo cree conveniente y sin que eso conlleve a realizar algún pago al CORIL SAB. Si al desinstalar la APLICACIÓN se originara algún problema en el dispositivo, CORIL SAB no se hará responsable.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '10. Jurisdicción y ley aplicable',
                    textoContenido:
                        'En caso surgiera alguna controversia o proceso judicial entre CORIL SAB y el Usuario, éstos se someterán exclusivamente a los Juzgados y Tribunales del Distrito Judicial de Lima, en Perú, renunciando a la posibilidad de someterse a otro fuero jurisdiccional.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '11. Limitaciones de responsabilidad',
                    textoContenido:
                        'CORIL SAB no se hace responsable por los daños que el Usuario pueda sufrir como consecuencia del uso de la APLICACIÓN, a excepción de aquellos que se compruebe que provengan de dolo o culpa inexcusable de CORIL SAB, según fuera el caso. CORIL SAB no se hace responsable por las actividades de phishing, vishing, smishing, skimming, pharming, keylogger, entre otras modalidades de fraude electrónico que el Usuario pueda realizar en detrimento de la cuenta propia y/o de la cuenta de un tercero. La exposición de fondos no autorizada, producto de las actividades ya mencionadas, entre otras modalidades de fraude electrónico, no genera responsabilidad alguna para CORIL SAB. El Usuario asume la responsabilidad total frente a CORIL SAB y/o frente a terceros por el uso indebido de los servicios regulados en estos Términos y Condiciones para operar con la APLICACIÓN. En tal sentido, exonera a CORIL SAB de cualquier responsabilidad.',
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const TermDesplegable(
                    tituloTexto: '12. Obligaciones del Cliente',
                    textoContenido:
                        'i) Descargar la aplicación en su dispositivo móvil para la utilización de la aplicación cuidando que la creación de claves, usuarios, contraseñas y demás seguridades se mantengan de su conocimiento y uso exclusivo.\nii)\tSeguir las recomendaciones impartidas por CORIL SAB para el manejo de la aplicación y/o el(los) instrumentos asociados al funcionamiento de la misma.\niii)\tCambiar periódicamente sus claves, usuarios, contraseñas y demás seguridades de acceso a la aplicación, custodiarlos en debida forma, no conservarlos en su teléfono celular ni en mensajes de datos remitidos o recibidos a través de este ni suministrarlos a terceros a fin de que nadie más tenga acceso a dicha información.\niv)\tUtilizar y custodiar su dispositivo móvil desde el cual accede a la APLICACIÓN de manera que no permita que terceras personas accedan a la aplicación mediante sus claves, usuarios, contraseñas y demás seguridades o firma electrónica, los cuales reconoce son de su exclusivo conocimiento, custodia, control y utilización, garantizando que la utilización del servicio la hará de manera directa y sin autorizados.\nv)\tUtilizar y custodiar diligentemente el funcionamiento de la APLICACIÓN e informar de manera inmediata a CORIL SAB en caso sufriera el extravío, robo, hurto o sustracción del dispositivo móvil o cuando considere que las seguridades propias de su utilización han sido comprometidas o conocidas por terceros a efectos de generar una contraseña provisional. En caso de no comunicarlo, su información quedará activa y habilitada para su acceso.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
