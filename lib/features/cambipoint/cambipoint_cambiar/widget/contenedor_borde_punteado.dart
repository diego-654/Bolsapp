import 'package:flutter/material.dart';

class ContenedorBordePunteado extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius; // Radio de las esquinas

  ContenedorBordePunteado({
    this.color = Colors.blue,
    this.strokeWidth = 1,
    this.radius = 5, // Radio por defecto de las esquinas
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    // Dibujar esquina superior izquierda
    canvas.drawArc(
      Rect.fromLTWH(0, 0, radius * 2, radius * 2),
      -3.14, // Desde -π (180°)
      1.57,  // Ángulo de 90 grados (π/2)
      false,
      paint,
    );

    // Dibujar esquina superior derecha
    canvas.drawArc(
      Rect.fromLTWH(size.width - radius * 2, 0, radius * 2, radius * 2),
      -1.57, // Desde -π/2 (90°)
      1.57,  // Ángulo de 90 grados (π/2)
      false,
      paint,
    );

    // Dibujar esquina inferior derecha
    canvas.drawArc(
      Rect.fromLTWH(size.width - radius * 2, size.height - radius * 2, radius * 2, radius * 2),
      0, // Desde 0 (0°)
      1.57,  // Ángulo de 90 grados (π/2)
      false,
      paint,
    );

    // Dibujar esquina inferior izquierda
    canvas.drawArc(
      Rect.fromLTWH(0, size.height - radius * 2, radius * 2, radius * 2),
      1.57, // Desde π/2 (90°)
      1.57,  // Ángulo de 90 grados (π/2)
      false,
      paint,
    );

    // Dibujar las líneas punteadas en los lados
    _drawDashedLine(canvas, Offset(radius, 0), Offset(size.width, 0), paint);
    _drawDashedLine(canvas, Offset(radius, size.height), Offset(size.width, size.height), paint);
    _drawDashedLine(canvas, Offset(0, radius), Offset(0, size.height), paint);
    _drawDashedLine(canvas, Offset(size.width, radius), Offset(size.width, size.height), paint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    double dashWidth = 10;
    double dashSpace = 3;
    double distance = (end - start).distance;
    double dashCount = (distance / (dashWidth + dashSpace)).floorToDouble();
    
    for (int i = 0; i < dashCount; i++) {
      double x = start.dx + (i * (dashWidth + dashSpace)) * ((end.dx - start.dx) / distance);
      double y = start.dy + (i * (dashWidth + dashSpace)) * ((end.dy - start.dy) / distance);
      canvas.drawLine(
        Offset(x, y),
        Offset(x + dashWidth * ((end.dx - start.dx) / distance), y + dashWidth * ((end.dy - start.dy) / distance)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
