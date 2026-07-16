import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

/// Writing & Tracing module with canvas-based letter tracing
class WritingScreen extends StatefulWidget {
  const WritingScreen({super.key});

  @override
  State<WritingScreen> createState() => _WritingScreenState();
}

class _WritingScreenState extends State<WritingScreen> {
  final List<Offset?> _points = [];
  int _currentLetterIndex = 0;
  bool _showGuide = true;
  double _strokeWidth = 6.0;

  final List<Map<String, String>> _letters = [
    {'letter': 'अ', 'name': 'a', 'word': 'अनार', 'meaning': 'Pomegranate'},
    {'letter': 'आ', 'name': 'aa', 'word': 'आम', 'meaning': 'Mango'},
    {'letter': 'इ', 'name': 'i', 'word': 'इमली', 'meaning': 'Tamarind'},
    {'letter': 'ई', 'name': 'ee', 'word': 'ईख', 'meaning': 'Sugarcane'},
    {'letter': 'उ', 'name': 'u', 'word': 'उल्लू', 'meaning': 'Owl'},
  ];

  void _clearCanvas() {
    setState(() => _points.clear());
  }

  void _nextLetter() {
    if (_currentLetterIndex < _letters.length - 1) {
      setState(() {
        _currentLetterIndex++;
        _points.clear();
      });
    }
  }

  void _prevLetter() {
    if (_currentLetterIndex > 0) {
      setState(() {
        _currentLetterIndex--;
        _points.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final letter = _letters[_currentLetterIndex];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0FFFD), Color(0xFFFFF8F0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.arrow_back_rounded, size: 22),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.writingModule.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '✍️ Writing Practice',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.writingModule,
                        ),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: _clearCanvas,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.refresh_rounded, size: 22),
                      ),
                    ),
                  ],
                ),
              ),

              // Progress
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_letters.length, (index) {
                    return Container(
                      width: index == _currentLetterIndex ? 32 : 10,
                      height: 10,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: index <= _currentLetterIndex
                            ? AppColors.writingModule
                            : AppColors.writingModule.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 24),

              // Letter display and info
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Big letter
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppColors.coolGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        letter['letter']!,
                        style: const TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${letter['letter']} - ${letter['word']}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        letter['meaning']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Drawing Canvas
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(
                        color: AppColors.accent.withValues(alpha: 0.2),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Stack(
                        children: [
                          // Guide letter
                          if (_showGuide)
                            Center(
                              child: Text(
                                letter['letter']!,
                                style: TextStyle(
                                  fontSize: 200,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.accent.withValues(alpha: 0.1),
                                ),
                              ),
                            ),

                          // Drawing area
                          GestureDetector(
                            onPanUpdate: (details) {
                              setState(() {
                                _points.add(details.localPosition);
                              });
                            },
                            onPanEnd: (_) {
                              setState(() => _points.add(null));
                            },
                            child: CustomPaint(
                              size: Size.infinite,
                              painter: _DrawingPainter(
                                points: _points,
                                strokeWidth: _strokeWidth,
                                color: AppColors.primary,
                              ),
                            ),
                          ),

                          // Guide toggle
                          Positioned(
                            top: 12,
                            right: 12,
                            child: GestureDetector(
                              onTap: () {
                                setState(() => _showGuide = !_showGuide);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _showGuide
                                      ? AppColors.accent.withValues(alpha: 0.1)
                                      : Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _showGuide
                                          ? Icons.visibility_rounded
                                          : Icons.visibility_off_rounded,
                                      size: 16,
                                      color: _showGuide
                                          ? AppColors.accent
                                          : Colors.grey,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Guide',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: _showGuide
                                            ? AppColors.accent
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Stroke width selector
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  children: [
                    const Icon(Icons.brush, size: 18, color: Colors.grey),
                    Expanded(
                      child: Slider(
                        value: _strokeWidth,
                        min: 2,
                        max: 14,
                        activeColor: AppColors.primary,
                        onChanged: (v) => setState(() => _strokeWidth = v),
                      ),
                    ),
                    const Icon(Icons.brush, size: 28, color: Colors.grey),
                  ],
                ),
              ),

              // Navigation buttons
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    OutlinedButton(
                      onPressed: _currentLetterIndex > 0 ? _prevLetter : null,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.arrow_back_rounded, size: 18),
                          SizedBox(width: 6),
                          Text('Previous'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Clear button
                    IconButton(
                      onPressed: _clearCanvas,
                      icon: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed:
                          _currentLetterIndex < _letters.length - 1
                              ? _nextLetter
                              : null,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Text('Next'),
                          SizedBox(width: 6),
                          Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom painter for drawing/tracing
class _DrawingPainter extends CustomPainter {
  final List<Offset?> points;
  final double strokeWidth;
  final Color color;

  _DrawingPainter({
    required this.points,
    required this.strokeWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) =>
      points.length != oldDelegate.points.length;
}
