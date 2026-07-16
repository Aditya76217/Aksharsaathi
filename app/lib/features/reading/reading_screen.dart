import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

/// Reading practice module with dyslexia-friendly text display
class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  int _currentWordIndex = 0;
  bool _isReadingAloud = false;
  double _fontSize = 22.0;
  double _letterSpacing = 1.0;
  double _wordSpacing = 4.0;
  double _lineHeight = 2.0;
  Color _overlayColor = Colors.transparent;
  bool _showSettings = false;

  // Sample lesson content
  final String _title = 'अ से अनार';
  final List<String> _words = [
    'अनार', 'एक', 'लाल', 'फल', 'है।',
    'इसके', 'अंदर', 'छोटे', 'छोटे', 'दाने', 'होते', 'हैं।',
    'अनार', 'खाने', 'में', 'मीठा', 'और', 'स्वादिष्ट', 'लगता', 'है।',
  ];

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'अनार किस रंग का होता है?',
      'options': ['लाल', 'नीला', 'हरा', 'पीला'],
      'correct': 0,
    },
    {
      'question': 'अनार के अंदर क्या होते हैं?',
      'options': ['पत्ते', 'दाने', 'फूल', 'बीज'],
      'correct': 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradientLight,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              _buildAppBar(),
              // Progress
              _buildProgressBar(),

              Expanded(
                child: Stack(
                  children: [
                    // Main content
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Lesson title
                          Center(
                            child: Text(
                              _title,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.readingModule.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '📖 Reading Practice',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.readingModule,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Reading Area
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 20,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                // Color overlay
                                if (_overlayColor != Colors.transparent)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: _overlayColor,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),

                                // Text with word highlighting
                                Wrap(
                                  spacing: _wordSpacing,
                                  runSpacing: _lineHeight * 10,
                                  children: _words.asMap().entries.map((entry) {
                                    final isHighlighted = entry.key == _currentWordIndex;
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _currentWordIndex = entry.key;
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isHighlighted
                                              ? AppColors.primary.withValues(alpha: 0.15)
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(6),
                                          border: isHighlighted
                                              ? Border.all(
                                                  color: AppColors.primary.withValues(alpha: 0.3),
                                                )
                                              : null,
                                        ),
                                        child: Text(
                                          entry.value,
                                          style: TextStyle(
                                            fontSize: _fontSize,
                                            letterSpacing: _letterSpacing,
                                            height: _lineHeight,
                                            fontWeight: isHighlighted
                                                ? FontWeight.w700
                                                : FontWeight.w400,
                                            color: isHighlighted
                                                ? AppColors.primary
                                                : AppColors.textPrimaryLight,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Action buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildActionButton(
                                Icons.skip_previous_rounded,
                                'Previous',
                                () {
                                  if (_currentWordIndex > 0) {
                                    setState(() => _currentWordIndex--);
                                  }
                                },
                              ),
                              const SizedBox(width: 16),
                              _buildPlayButton(),
                              const SizedBox(width: 16),
                              _buildActionButton(
                                Icons.skip_next_rounded,
                                'Next',
                                () {
                                  if (_currentWordIndex < _words.length - 1) {
                                    setState(() => _currentWordIndex++);
                                  }
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Comprehension Section
                          const Text(
                            'Let\'s Check! 🧠',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ..._questions.map((q) => _buildQuestionCard(q)),
                        ],
                      ),
                    ),

                    // Settings panel
                    if (_showSettings) _buildSettingsPanel(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_rounded, size: 22),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.xpGold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Text('⭐', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 4),
                Text(
                  '+50 XP',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.xpGold.withValues(alpha: 0.8 + 0.2),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              setState(() => _showSettings = !_showSettings);
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _showSettings ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Icon(
                Icons.tune_rounded,
                size: 22,
                color: _showSettings ? Colors.white : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final progress = (_currentWordIndex + 1) / _words.length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: progress,
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          minHeight: 6,
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: () {
        setState(() => _isReadingAloud = !_isReadingAloud);
        // TODO: Trigger TTS
      },
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          _isReadingAloud ? Icons.pause_rounded : Icons.play_arrow_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Icon(icon, size: 24, color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question['question'] as String,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            (question['options'] as List).length,
            (index) {
              final option = question['options'][index] as String;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    side: BorderSide(color: Colors.grey.shade300),
                    backgroundColor: Colors.grey.shade50,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      option,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsPanel() {
    return Positioned(
      right: 16,
      top: 8,
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Display Settings',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            // Font Size
            _buildSliderSetting(
              'Text Size',
              _fontSize,
              14,
              32,
              (v) => setState(() => _fontSize = v),
            ),

            // Letter Spacing
            _buildSliderSetting(
              'Letter Spacing',
              _letterSpacing,
              0,
              4,
              (v) => setState(() => _letterSpacing = v),
            ),

            // Word Spacing
            _buildSliderSetting(
              'Word Spacing',
              _wordSpacing,
              0,
              12,
              (v) => setState(() => _wordSpacing = v),
            ),

            // Line Height
            _buildSliderSetting(
              'Line Height',
              _lineHeight,
              1.2,
              3.0,
              (v) => setState(() => _lineHeight = v),
            ),

            const SizedBox(height: 8),
            const Text(
              'Color Overlay',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _buildOverlayCircle(Colors.transparent, 'None'),
                _buildOverlayCircle(const Color(0x33FFF8DC), 'Cream'),
                _buildOverlayCircle(const Color(0x33BBDEFB), 'Blue'),
                _buildOverlayCircle(const Color(0x33C8E6C9), 'Green'),
                _buildOverlayCircle(const Color(0x33FFE0B2), 'Peach'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderSetting(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.primary.withValues(alpha: 0.1),
            thumbColor: AppColors.primary,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildOverlayCircle(Color color, String label) {
    final isSelected = _overlayColor == color;
    return GestureDetector(
      onTap: () => setState(() => _overlayColor = color),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color == Colors.transparent ? Colors.white : color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: color == Colors.transparent
            ? const Icon(Icons.block, size: 16, color: Colors.grey)
            : null,
      ),
    );
  }
}
