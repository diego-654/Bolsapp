import 'package:flutter/material.dart';

class CambioRow extends StatelessWidget {
  final String tipoCambio;
  final double monto;
  final String accionText;
  const CambioRow({
    super.key,
    required this.tipoCambio,
    required this.monto,
    required this.accionText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          accionText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            height: 18 / 16,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
        Text(
          '${tipoCambio == 'PEN' ? 'S/' : '\$'} $monto',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            height: 18 / 16,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
      ],
    );
  }
}
