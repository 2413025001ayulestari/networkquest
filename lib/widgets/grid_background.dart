
part of '../main.dart';

class GridBackground extends StatelessWidget {
  final Widget child;

  const GridBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: GridPainter(isDark: isDark),
            ),
          ),
          SafeArea(
            child: child,
          ),
        ],
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  final bool isDark;

  GridPainter({
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isDark
          ? const Color(0xFF153653)
          : const Color(0xFFBBDCEB)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 32) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = 0; y < size.height; y += 32) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    final glow = Paint()
      ..shader = RadialGradient(
        colors: isDark
            ? const [
                Color(0x3321D4FD),
                Colors.transparent,
              ]
            : const [
                Color(0x3387DFFF),
                Colors.transparent,
              ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * 0.82,
            size.height * 0.18,
          ),
          radius: 220,
        ),
      );

    canvas.drawCircle(
      Offset(size.width * 0.82, size.height * 0.18),
      220,
      glow,
    );
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}
