import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';


class PerfumeBottle extends StatelessWidget {
  const PerfumeBottle({
    super.key,
    required this.shape,
    required this.liquid,
    this.height = 140,
  });

  final int shape;
  final Color liquid;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: height * 0.7,
      child: CustomPaint(painter: _BottlePainter(shape, liquid)),
    );
  }
}

class _BottlePainter extends CustomPainter {
  _BottlePainter(this.shape, this.liquid);

  final int shape;
  final Color liquid;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;

    final Path body = switch (shape) {
      1 => Path()
        ..addOval(Rect.fromCircle(center: Offset(.5 * w, .68 * h), radius: .42 * w)),
      2 => Path()
        ..addRRect(RRect.fromRectAndRadius(
            Rect.fromLTRB(.24 * w, .32 * h, .76 * w, .97 * h),
            const Radius.circular(8))),
      _ => Path()
        ..addRRect(RRect.fromRectAndRadius(
            Rect.fromLTRB(.10 * w, .40 * h, .90 * w, .97 * h),
            const Radius.circular(14))),
    };
    final bounds = body.getBounds();

    
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(
      Rect.fromLTRB(0, bounds.top + bounds.height * .22, w, h),
      Paint()..color = liquid,
    );
    canvas.restore();

    
    canvas.drawPath(
      body,
      Paint()
        ..color = AppColors.brownDarkSurface
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );

    
    canvas.drawLine(
      Offset(bounds.left + bounds.width * .16, bounds.top + bounds.height * .30),
      Offset(bounds.left + bounds.width * .16, bounds.bottom - bounds.height * .16),
      Paint()
        ..color = Colors.white.withOpacity(.55)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

   
    final label = Rect.fromCenter(
      center: Offset(bounds.center.dx, bounds.top + bounds.height * .62),
      width: bounds.width * .46,
      height: bounds.height * .24,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(label, const Radius.circular(3)),
      Paint()..color = AppColors.cream,
    );
    final line = Paint()
      ..color = AppColors.brownDarkSurface
      ..strokeWidth = 1.4;
    canvas.drawLine(Offset(label.left + 5, label.center.dy - 3),
        Offset(label.right - 5, label.center.dy - 3), line);
    canvas.drawLine(Offset(label.left + 9, label.center.dy + 4),
        Offset(label.right - 9, label.center.dy + 4), line);

   
    canvas.drawRect(
      Rect.fromLTRB(.42 * w, .27 * h, .58 * w, bounds.top + 2),
      Paint()..color = AppColors.brownDarkSurface,
    );

    
    final cap = RRect.fromRectAndRadius(
      Rect.fromLTRB(.32 * w, .04 * h, .68 * w, .28 * h),
      const Radius.circular(6),
    );
    canvas.drawRRect(cap, Paint()..color = AppColors.mocha);
    canvas.drawRect(
      Rect.fromLTRB(.32 * w, .22 * h, .68 * w, .245 * h),
      Paint()..color = AppColors.babyBlue,
    );
  }

  @override
  bool shouldRepaint(covariant _BottlePainter old) =>
      old.shape != shape || old.liquid != liquid;
}