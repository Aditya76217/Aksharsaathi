import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

/// Vocabulary building module with picture-word association
class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  int _currentCardIndex = 0;
  bool _isFlipped = false;

  final List<Map<String, String>> _words = [
    {'hindi': 'सूरज', 'english': 'Sun', 'emoji': '☀️', 'sentence': 'सूरज रोज़ सुबह निकलता है।'},
    {'hindi': 'पानी', 'english': 'Water', 'emoji': '💧', 'sentence': 'पानी पीना ज़रूरी है।'},
    {'hindi': 'पेड़', 'english': 'Tree', 'emoji': '🌳', 'sentence': 'पेड़ हमें छाया देते हैं।'},
    {'hindi': 'तारा', 'english': 'Star', 'emoji': '⭐', 'sentence': 'रात में तारे चमकते हैं।'},
    {'hindi': 'फूल', 'english': 'Flower', 'emoji': '🌸', 'sentence': 'फूल बगीचे में खिलते हैं।'},
    {'hindi': 'मछली', 'english': 'Fish', 'emoji': '🐟', 'sentence': 'मछली पानी में तैरती है।'},
    {'hindi': 'पक्षी', 'english': 'Bird', 'emoji': '🐦', 'sentence': 'पक्षी आकाश में उड़ते हैं।'},
    {'hindi': 'चाँद', 'english': 'Moon', 'emoji': '🌙', 'sentence': 'चाँद रात को चमकता है।'},
  ];

  void _nextCard() {
    if (_currentCardIndex < _words.length - 1) {
      setState(() {
        _currentCardIndex++;
        _isFlipped = false;
      });
    }
  }

  void _prevCard() {
    if (_currentCardIndex > 0) {
      setState(() {
        _currentCardIndex--;
        _isFlipped = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = _words[_currentCardIndex];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFCF0), Color(0xFFFFF8F0)],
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
                        color: AppColors.vocabularyModule.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '📚 Vocabulary Builder',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.vocabularyModule.withValues(alpha: 0.8 + 0.2),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_currentCardIndex + 1}/${_words.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Progress bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (_currentCardIndex + 1) / _words.length,
                    backgroundColor: AppColors.vocabularyModule.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.vocabularyModule,
                    ),
                    minHeight: 6,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Flashcard
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isFlipped = !_isFlipped),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: ScaleTransition(
                            scale: animation,
                            child: child,
                          ),
                        );
                      },
                      child: _isFlipped
                          ? _buildCardBack(word)
                          : _buildCardFront(word),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Tap hint
              Text(
                'Tap the card to ${_isFlipped ? "see word" : "see details"} 👆',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 24),

              // Navigation
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    // Previous
                    OutlinedButton(
                      onPressed: _currentCardIndex > 0 ? _prevCard : null,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Icon(Icons.arrow_back_rounded),
                    ),
                    const SizedBox(width: 12),

                    // Speak
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          // TODO: Trigger TTS
                        },
                        icon: const Icon(Icons.volume_up_rounded),
                        label: const Text('Listen'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: AppColors.accent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Learned
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _nextCard,
                        icon: const Icon(Icons.check_rounded),
                        label: const Text('Learned!'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: AppColors.success,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Next
                    OutlinedButton(
                      onPressed: _currentCardIndex < _words.length - 1
                          ? _nextCard
                          : null,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardFront(Map<String, String> word) {
    return Container(
      key: const ValueKey('front'),
      decoration: BoxDecoration(
        gradient: AppColors.sunsetGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              word['emoji']!,
              style: const TextStyle(fontSize: 80),
            ),
            const SizedBox(height: 24),
            Text(
              word['hindi']!,
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              word['english']!,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(Map<String, String> word) {
    return Container(
      key: const ValueKey('back'),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            word['emoji']!,
            style: const TextStyle(fontSize: 60),
          ),
          const SizedBox(height: 24),
          Text(
            word['hindi']!,
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            word['english']!,
            style: TextStyle(
              fontSize: 20,
              color: AppColors.textSecondaryLight,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          const Text(
            'Example Sentence:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.accent.withValues(alpha: 0.2),
              ),
            ),
            child: Text(
              word['sentence']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                height: 1.6,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
