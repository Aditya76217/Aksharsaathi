import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

/// Phonics module with sound-letter matching games
class PhonicsScreen extends StatefulWidget {
  const PhonicsScreen({super.key});

  @override
  State<PhonicsScreen> createState() => _PhonicsScreenState();
}

class _PhonicsScreenState extends State<PhonicsScreen> {
  int _currentLevel = 0;
  int _score = 0;
  int _selectedAnswer = -1;
  bool _answered = false;

  final List<Map<String, dynamic>> _levels = [
    {
      'type': 'letter_match',
      'prompt': 'Which letter makes the "ka" sound?',
      'promptHindi': 'कौन सा अक्षर "क" की ध्वनि बनाता है?',
      'options': ['क', 'ख', 'ग', 'घ'],
      'correct': 0,
      'sound': 'ka',
    },
    {
      'type': 'letter_match',
      'prompt': 'Find the letter that sounds like "cha"',
      'promptHindi': '"च" की ध्वनि वाला अक्षर खोजें',
      'options': ['ज', 'च', 'छ', 'झ'],
      'correct': 1,
      'sound': 'cha',
    },
    {
      'type': 'matra_match',
      'prompt': 'Add the matra to make "की"',
      'promptHindi': 'मात्रा लगाकर "की" बनाएं',
      'options': ['कि', 'की', 'कु', 'कू'],
      'correct': 1,
      'sound': 'kee',
    },
    {
      'type': 'blend',
      'prompt': 'What word do these sounds make? क + अ + म',
      'promptHindi': 'ये ध्वनियाँ क्या शब्द बनाती हैं? क + अ + म',
      'options': ['कम', 'काम', 'कोम', 'किम'],
      'correct': 0,
      'sound': 'kam',
    },
  ];

  void _checkAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == _levels[_currentLevel]['correct']) {
        _score += 10;
      }
    });

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted && _currentLevel < _levels.length - 1) {
        setState(() {
          _currentLevel++;
          _selectedAnswer = -1;
          _answered = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final level = _levels[_currentLevel];
    final correct = level['correct'] as int;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF0F0), Color(0xFFFFF8F0)],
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
                    // Score
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Text('🎯', style: TextStyle(fontSize: 18)),
                          const SizedBox(width: 6),
                          Text(
                            'Score: $_score',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_levels.length, (index) {
                  return Container(
                    width: index == _currentLevel ? 32 : 10,
                    height: 10,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: index <= _currentLevel
                          ? AppColors.secondary
                          : AppColors.secondary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),

              // Question type badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.phonicsModule.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '🔤 ${(level['type'] as String).replaceAll('_', ' ').toUpperCase()}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.phonicsModule,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Sound icon & prompt
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: AppColors.warmGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.volume_up_rounded,
                  color: Colors.white,
                  size: 48,
                ),
              ),
              const SizedBox(height: 24),

              // Question text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    Text(
                      level['promptHindi'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      level['prompt'] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Answer options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.8,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: (level['options'] as List).length,
                  itemBuilder: (context, index) {
                    final option = level['options'][index] as String;
                    final isSelected = _selectedAnswer == index;
                    final isCorrect = index == correct;

                    Color bgColor = Colors.white;
                    Color borderColor = Colors.grey.shade200;
                    Color textColor = AppColors.textPrimaryLight;

                    if (_answered) {
                      if (isCorrect) {
                        bgColor = AppColors.success.withValues(alpha: 0.1);
                        borderColor = AppColors.success;
                        textColor = AppColors.success;
                      } else if (isSelected && !isCorrect) {
                        bgColor = AppColors.error.withValues(alpha: 0.1);
                        borderColor = AppColors.error;
                        textColor = AppColors.error;
                      }
                    } else if (isSelected) {
                      bgColor = AppColors.primary.withValues(alpha: 0.1);
                      borderColor = AppColors.primary;
                    }

                    return GestureDetector(
                      onTap: () => _checkAnswer(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: borderColor, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                option,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                ),
                              ),
                              if (_answered && isCorrect)
                                const Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Icon(
                                    Icons.check_circle_rounded,
                                    color: AppColors.success,
                                    size: 24,
                                  ),
                                ),
                              if (_answered && isSelected && !isCorrect)
                                const Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Icon(
                                    Icons.cancel_rounded,
                                    color: AppColors.error,
                                    size: 24,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const Spacer(),

              // Feedback area
              if (_answered)
                Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _selectedAnswer == correct
                        ? AppColors.success.withValues(alpha: 0.1)
                        : AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _selectedAnswer == correct ? '🎉' : '💪',
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedAnswer == correct
                              ? 'Great job! That\'s correct! +10 XP'
                              : 'Keep trying! The correct answer is highlighted.',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: _selectedAnswer == correct
                                ? AppColors.success
                                : AppColors.error,
                          ),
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
