import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class ClockWidget extends StatefulWidget {
  const ClockWidget({super.key});

  @override
  State<ClockWidget> createState() => _ClockWidgetState();
}

class _ClockWidgetState extends State<ClockWidget> {
  late DateTime _now;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hour = _now.hour;
    final minute = _now.minute;
    final second = _now.second;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF151C30), Color(0xFF1A1040)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF6C63FF).withOpacity(0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: 180,
            height: 180,
            child: CustomPaint(
              painter: _AnalogClockPainter(
                hour: hour,
                minute: minute,
                second: second,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}'
            ':${second.toString().padLeft(2, '0')}',
            style: const TextStyle(
              color: Color(0xFFF8FAFC),
              fontSize: 36,
              fontWeight: FontWeight.w300,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${_now.year}/${_now.month.toString().padLeft(2, '0')}/${_now.day.toString().padLeft(2, '0')}',
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnalogClockPainter extends CustomPainter {
  final int hour;
  final int minute;
  final int second;

  _AnalogClockPainter({
    required this.hour,
    required this.minute,
    required this.second,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;

    final outerPaint = Paint()
      ..color = const Color(0xFF6C63FF).withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius, outerPaint);

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF6C63FF).withOpacity(0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, glowPaint);

    for (int i = 1; i <= 12; i++) {
      final angle = (i * 30 - 90) * math.pi / 180;
      final markerPaint = Paint()
        ..color = i % 3 == 0
            ? const Color(0xFFF8FAFC)
            : const Color(0xFF475569)
        ..style = PaintingStyle.fill;

      final x = center.dx + (radius - 20) * math.cos(angle);
      final y = center.dy + (radius - 20) * math.sin(angle);
      canvas.drawCircle(Offset(x, y), i % 3 == 0 ? 3.0 : 1.5, markerPaint);
    }

    final hourAngle = ((hour % 12) * 30 + minute * 0.5 - 90) * math.pi / 180;
    final hourHandPaint = Paint()
      ..color = const Color(0xFFF8FAFC)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      Offset(center.dx + (radius * 0.45) * math.cos(hourAngle),
          center.dy + (radius * 0.45) * math.sin(hourAngle)),
      hourHandPaint,
    );

    final minuteAngle = (minute * 6 - 90) * math.pi / 180;
    final minuteHandPaint = Paint()
      ..color = const Color(0xFF00D9FF)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      Offset(center.dx + (radius * 0.65) * math.cos(minuteAngle),
          center.dy + (radius * 0.65) * math.sin(minuteAngle)),
      minuteHandPaint,
    );

    final secondAngle = (second * 6 - 90) * math.pi / 180;
    final secondHandPaint = Paint()
      ..color = const Color(0xFFFF6B6B)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      Offset(center.dx + (radius * 0.75) * math.cos(secondAngle),
          center.dy + (radius * 0.75) * math.sin(secondAngle)),
      secondHandPaint,
    );

    final centerPaint = Paint()
      ..color = const Color(0xFF6C63FF)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 6, centerPaint);
    final innerDot = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 3, innerDot);
  }

  @override
  bool shouldRepaint(covariant _AnalogClockPainter oldDelegate) => true;
}
