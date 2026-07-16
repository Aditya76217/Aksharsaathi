import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  // Gamification stats
  int _xp = 1250;
  int _coins = 120;
  int _streak = 7;
  int _level = 5;

  // Sound Match Game State
  bool _isGameCompleted = false;

  void _openPhonicsGameDialog() {
    List<Map<String, dynamic>> gameCards = [
      {'id': 's1', 'type': 'sound', 'content': 'अ (a) 🔊', 'pairId': 'm1'},
      {'id': 's2', 'type': 'sound', 'content': 'आ (aa) 🔊', 'pairId': 'm2'},
      {'id': 's3', 'type': 'sound', 'content': 'इ (i) 🔊', 'pairId': 'm3'},
      {'id': 's4', 'type': 'sound', 'content': 'क (ka) 🔊', 'pairId': 'm4'},
      {'id': 's5', 'type': 'sound', 'content': 'म (ma) 🔊', 'pairId': 'm5'},
      {'id': 'm1', 'type': 'word', 'content': '🍎 Anar', 'pairId': 's1'},
      {'id': 'm2', 'type': 'word', 'content': '🥭 Aam', 'pairId': 's2'},
      {'id': 'm3', 'type': 'word', 'content': '🍇 Imli', 'pairId': 's3'},
      {'id': 'm4', 'type': 'word', 'content': '🌸 Kamal', 'pairId': 's4'},
      {'id': 'm5', 'type': 'word', 'content': '🐟 Machhli', 'pairId': 's5'},
    ]..shuffle();

    String? selectedId;
    List<String> matchedIds = [];
    String feedback = 'Tap a sound card, then tap its match!';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            void handleCardTap(Map<String, dynamic> card) {
              final cardId = card['id'] as String;
              if (matchedIds.contains(cardId)) return;

              if (selectedId == null) {
                setDialogState(() {
                  selectedId = cardId;
                  feedback = card['type'] == 'sound'
                      ? 'Find the matching word!'
                      : 'Find the matching sound!';
                });
                return;
              }

              if (selectedId == cardId) {
                setDialogState(() {
                  selectedId = null;
                });
                return;
              }

              final firstCard = gameCards.firstWhere((c) => c['id'] == selectedId);
              if (firstCard['pairId'] == cardId || card['pairId'] == selectedId) {
                setDialogState(() {
                  matchedIds.addAll([selectedId!, cardId]);
                  selectedId = null;
                  feedback = 'Correct match! 🎉';
                });

                if (matchedIds.length == gameCards.length) {
                  setDialogState(() {
                    feedback = 'Level Cleared! +50 XP, +15 Coins!';
                  });
                  Future.delayed(const Duration(milliseconds: 1500), () {
                    if (context.mounted) {
                      Navigator.of(context).pop();
                      setState(() {
                        _xp += 50;
                        _coins += 15;
                        _isGameCompleted = true;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('🎉 Victory! +50 XP and +15 Coins added!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  });
                }
              } else {
                setDialogState(() {
                  feedback = 'Try again! ❌';
                  selectedId = null;
                });
              }
            }

            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Row(
                children: [
                  Text('🔤 Phonics Sound Match'),
                  Spacer(),
                  Text('🌟', style: TextStyle(fontSize: 24)),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      feedback,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimaryLight),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.maxFinite,
                    height: 280,
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2.2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: gameCards.length,
                      itemBuilder: (context, index) {
                        final card = gameCards[index];
                        final cardId = card['id'] as String;
                        final isSelected = selectedId == cardId;
                        final isMatched = matchedIds.contains(cardId);

                        return GestureDetector(
                          onTap: () => handleCardTap(card),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 100),
                            decoration: BoxDecoration(
                              color: isMatched
                                  ? Colors.green.shade50
                                  : isSelected
                                      ? AppColors.primary.withValues(alpha: 0.1)
                                      : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isMatched
                                    ? Colors.green
                                    : isSelected
                                        ? AppColors.primary
                                        : Colors.grey.shade300,
                                width: isSelected || isMatched ? 2.5 : 1.5,
                              ),
                              boxShadow: isMatched
                                  ? null
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05),
                                        offset: const Offset(0, 3),
                                        blurRadius: 2,
                                      ),
                                    ],
                            ),
                            alignment: Alignment.center,
                            child: isMatched
                                ? const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.check_circle_rounded, color: Colors.green, size: 18),
                                      SizedBox(width: 4),
                                      Text('Done', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                    ],
                                  )
                                : Text(
                                    card['content'] as String,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Quit Game', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradientLight,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Top bar with greeting and avatar
                _buildHeader(),
                const SizedBox(height: 24),

                // Daily Progress Card
                _buildDailyProgressCard(),
                const SizedBox(height: 24),

                // Streak, XP & Level Row
                _buildStatsRow(),
                const SizedBox(height: 24),

                // Learning Modules
                const Text(
                  'Learning Modules',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 16),
                _buildModuleGrid(),
                const SizedBox(height: 24),

                // Continue Learning
                const Text(
                  'Continue Learning',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 16),
                _buildContinueLearningCard(),
                const SizedBox(height: 24),

                // Recent Achievements
                const Text(
                  'Recent Achievements',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 16),
                _buildAchievementRow(),
                const SizedBox(height: 100), // Bottom padding for nav bar
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        // Avatar
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Center(
            child: Text('🦉', style: TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, Champion! 👋',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              Text(
                'Ready for today\'s adventure?',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondaryLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        // Active assigned teacher link indicator
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                title: const Text('My AI Allocated Teacher 👩‍🏫'),
                content: const Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: Ms. Priya Sharma', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('Languages: Hindi & English'),
                    SizedBox(height: 4),
                    Text('Specialty: Dyslexia Support'),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ],
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200, width: 1.5),
            ),
            child: const Row(
              children: [
                Text('👩‍🏫 ', style: TextStyle(fontSize: 14)),
                Text('Teacher', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDailyProgressCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily Goal',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isGameCompleted ? '4 of 5 Lessons' : '3 of 5 Lessons',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _isGameCompleted ? 0.8 : 0.6,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isGameCompleted ? '1 more to go! 💪' : '2 more to go! 💪',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                _isGameCompleted ? '80%' : '60%',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatCard(
          '🔥',
          '$_streak',
          'Day Streak',
          AppColors.streakOrange,
        ),
        const SizedBox(width: 12),
        _buildStatCard(
          '⭐',
          '$_xp',
          'Total XP',
          AppColors.xpGold,
        ),
        const SizedBox(width: 12),
        _buildStatCard(
          '🏆',
          'Lv. $_level',
          'Level',
          AppColors.levelPurple,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String emoji,
    String value,
    String label,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondaryLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.15,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildModuleCard('📖', 'Reading', 'Practice reading', AppColors.readingModule, 0.75, () => context.go('/reading')),
        _buildModuleCard('🔤', 'Phonics Match', 'Play Matching Game', AppColors.phonicsModule, _isGameCompleted ? 1.0 : 0.45, _openPhonicsGameDialog),
        _buildModuleCard('✍️', 'Writing', 'Trace & write', AppColors.writingModule, 0.30, () => context.go('/writing')),
        _buildModuleCard('📚', 'Vocabulary', 'Learn words', AppColors.vocabularyModule, 0.60, () => context.go('/vocabulary')),
      ],
    );
  }

  Widget _buildModuleCard(String emoji, String title, String subtitle, Color color, double progress, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: color.withValues(alpha: 0.1),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  emoji,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.textSecondaryLight,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: color.withValues(alpha: 0.1),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueLearningCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.warmGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('📖', style: TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'अ से अनार',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Reading • Lesson 3 of 10',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => context.go('/reading'),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementRow() {
    final achievements = [
      ('🌟', 'First Steps', 'Complete 1 lesson'),
      ('🔥', 'On Fire!', '3-day streak'),
      ('📖', 'Bookworm', 'Read 5 stories'),
      ('🎯', 'Sharpshooter', '100% accuracy'),
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: achievements.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final (emoji, title, desc) = achievements[index];
          final isEarned = index < 2 || (index == 3 && _isGameCompleted);

          return Container(
            width: 110,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isEarned ? Colors.white : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
              border: isEarned
                  ? Border.all(color: AppColors.xpGold.withValues(alpha: 0.5))
                  : null,
              boxShadow: isEarned
                  ? [
                      BoxShadow(
                        color: AppColors.xpGold.withValues(alpha: 0.2),
                        blurRadius: 8,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emoji,
                  style: TextStyle(
                    fontSize: 28,
                    color: isEarned ? null : Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isEarned
                        ? AppColors.textPrimaryLight
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
