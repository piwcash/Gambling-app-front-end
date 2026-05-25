import 'package:flutter/material.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class PitchLineWidget extends StatelessWidget {
  const PitchLineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _PitchPainter());
  }
}

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final touchLine = Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1);
    canvas.drawRect(touchLine, linePaint);

    _drawCornerArc(canvas, Offset.zero, 13, 0, 1.5708, linePaint);
    _drawCornerArc(
      canvas,
      Offset(size.width, 0),
      13,
      1.5708,
      1.5708,
      linePaint,
    );
    _drawCornerArc(
      canvas,
      Offset(size.width, size.height),
      13,
      3.1416,
      1.5708,
      linePaint,
    );
    _drawCornerArc(
      canvas,
      Offset(0, size.height),
      13,
      -1.5708,
      1.5708,
      linePaint,
    );

    final centerY = size.height * 0.50;
    canvas.drawLine(Offset(0, centerY), Offset(size.width, centerY), linePaint);
    canvas.drawCircle(
      Offset(size.width / 2, centerY),
      size.width * 0.15,
      linePaint,
    );

    _drawPenaltyArea(canvas, size, true, linePaint);
    _drawPenaltyArea(canvas, size, false, linePaint);
  }

  void _drawPenaltyArea(Canvas canvas, Size size, bool isTop, Paint paint) {
    final penaltyWidth = size.width * 0.63;
    final penaltyHeight = size.height * 0.17;
    final goalWidth = size.width * 0.32;
    final goalHeight = size.height * 0.085;
    final areaLeft = (size.width - penaltyWidth) / 2;
    final goalLeft = (size.width - goalWidth) / 2;

    if (isTop) {
      canvas.drawRect(
        Rect.fromLTWH(areaLeft, 0, penaltyWidth, penaltyHeight),
        paint,
      );
      canvas.drawRect(Rect.fromLTWH(goalLeft, 0, goalWidth, goalHeight), paint);
      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(size.width / 2, penaltyHeight),
          radius: size.width * 0.15,
        ),
        0,
        3.1416,
        false,
        paint,
      );
      return;
    }

    final areaTop = size.height - penaltyHeight;
    final goalTop = size.height - goalHeight;

    canvas.drawRect(
      Rect.fromLTWH(areaLeft, areaTop, penaltyWidth, penaltyHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(goalLeft, goalTop, goalWidth, goalHeight),
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(size.width / 2, areaTop),
        radius: size.width * 0.15,
      ),
      3.1416,
      3.1416,
      false,
      paint,
    );
  }

  void _drawCornerArc(
    Canvas canvas,
    Offset center,
    double radius,
    double startAngle,
    double sweepAngle,
    Paint paint,
  ) {
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _PitchPainter oldDelegate) => false;
}
