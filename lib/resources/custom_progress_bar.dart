import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';


class SlopingProgressBar extends StatefulWidget {
  final double maxValue;
  final List<double> pointMarkers;
  final Function(double) onPointSelected;
  final double currentValue;

  const SlopingProgressBar({
    Key? key,
    required this.maxValue,
    required this.pointMarkers,
    required this.onPointSelected,
    required this.currentValue,
  }) : super(key: key);

  @override
  State<SlopingProgressBar> createState() => _SlopingProgressBarState();
}

class _SlopingProgressBarState extends State<SlopingProgressBar> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTapDown: (details) {
            _handleTap(details.localPosition.dx, constraints.maxWidth);
          },
          child: CustomPaint(
            size: Size(constraints.maxWidth, 50.h),
            painter: _SlopingProgressPainter(
              maxValue: widget.maxValue,
              pointMarkers: widget.pointMarkers,
              currentValue: widget.currentValue,
            ),
          ),
        );
      },
    );
  }

  void _handleTap(double dx, double width) {
    // Convert tap position to value
    double percentage = dx / width;
    double value = percentage * widget.maxValue;

    // Find nearest marker
    double nearestMarker = widget.pointMarkers.reduce((a, b) {
      return (value - a).abs() < (value - b).abs() ? a : b;
    });

    widget.onPointSelected(nearestMarker);
  }
}

class _SlopingProgressPainter extends CustomPainter {
  final double maxValue;
  final List<double> pointMarkers;
  final double currentValue;

  _SlopingProgressPainter({
    required this.maxValue,
    required this.pointMarkers,
    required this.currentValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black12!
      ..style = PaintingStyle.fill;

    // Draw background slope
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height * 0.7)
      ..lineTo(size.width, size.height * 0.1)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);

    // Draw filled portion
    if (currentValue > 0) {
      final fillPaint = Paint()
        ..color = primaryColor1
        ..style = PaintingStyle.fill;

      final fillWidth = (currentValue / maxValue) * size.width;
      final fillPath = Path()
        ..moveTo(0, size.height)
        ..lineTo(0, size.height * 0.7)
        ..lineTo(fillWidth, size.height * 0.7 - (fillWidth / size.width) * (size.height * 0.6))
        ..lineTo(fillWidth, size.height)
        ..close();

      canvas.drawPath(fillPath, fillPaint);
    }

    // Draw point markers
    final markerPaint = Paint()
      ..color = hintColor
      ..style = PaintingStyle.fill;

    final textPaint = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    for (double point in pointMarkers) {
      final x = (point / maxValue) * size.width;
      final y = size.height * 0.7 - (x / size.width) * (size.height * 0.6);

      // Draw marker dot
      canvas.drawCircle(Offset(x, y), 2.sp, markerPaint);

      // Draw point value text
      textPaint.text = TextSpan(
        text: point.toStringAsFixed(0),
        style: CommonMethods.setTextStyle(AppFontStyleAndSize.tinyText, AppFontStyleAndSize.medium),
        // style: TextStyle(color: Colors.black54, fontSize: 12),
      );
      textPaint.layout();
      textPaint.paint(
        canvas,
        Offset(x - textPaint.width / 2, y - 20.h),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}