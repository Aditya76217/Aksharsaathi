import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Story-driven quest screen stylized like a Pokémon/Duolingo adventure map
class QuestsScreen extends StatelessWidget {
  const QuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8EEF5), Color(0xFFF0F4F8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Header
                const Text(
                  'Quest Map 🗺️',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Explore pathways and defeat sound challenges!',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),

                // Active quest card
                _buildActiveQuestCard(context),
                const SizedBox(height: 32),

                // Chapter title
                const Row(
                  children: [
                    Icon(Icons.stars_rounded, color: AppColors.levelPurple),
                    SizedBox(width: 8),
                    Text(
                      'Chapter 1: The Owl\'s Journey',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.levelPurple,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Quest path nodes
                ..._buildQuestPath(context),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveQuestCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '⚡ ACTIVE QUEST',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'The Letter Kingdom 👑',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Help Akshar the Owl find the missing letters and restore the kingdom! Complete reading and phonics activities to progress.',
            style: TextStyle(
              fontSize: 13.5,
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          
          // Progress bar
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: const LinearProgressIndicator(
                    value: 0.6,
                    backgroundColor: Colors.white24,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '3/5',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          Row(
            children: [
              _buildQuestReward('⭐', '200 XP'),
              const SizedBox(width: 12),
              _buildQuestReward('🪙', '15 Coins'),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      offset: const Offset(0, 3),
                    )
                  ]
                ),
                child: const Text(
                  'Continue →',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuestReward(String emoji, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildQuestPath(BuildContext context) {
    final quests = [
      _QuestNode('Meet the Vowels', 'Learn अ, आ, इ, ई, उ', true, true),
      _QuestNode('Consonant Crew', 'Discover क, ख, ग, घ', true, true),
      _QuestNode('Matra Magic', 'Practice matra markings', true, false), // Active Node
      _QuestNode('Word Builder', 'Create your first words', false, false),
      _QuestNode('Story Time', 'Read your first story!', false, false),
    ];

    return List.generate(quests.length, (index) {
      final quest = quests[index];
      return _buildQuestNode(context, quest, index, quests.length);
    });
  }

  Widget _buildQuestNode(BuildContext context, _QuestNode quest, int index, int total) {
    final isActive = quest.isUnlocked && !quest.isCompleted;

    return Column(
      children: [
        Row(
          children: [
            // Left Connector Path Node column
            SizedBox(
              width: 60,
              child: Column(
                children: [
                  if (index > 0)
                    Container(
                      width: 4,
                      height: 25,
                      color: quest.isUnlocked
                          ? AppColors.primary
                          : Colors.grey.shade300,
                    ),
                  Container(
                    width: isActive ? 52 : 44,
                    height: isActive ? 52 : 44,
                    decoration: BoxDecoration(
                      color: quest.isCompleted
                          ? AppColors.success
                          : isActive
                              ? AppColors.accent
                              : Colors.grey.shade300,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: AppColors.accent.withValues(alpha: 0.4),
                                blurRadius: 12,
                                spreadRadius: 2,
                              ),
                            ]
                          : [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                offset: const Offset(0, 3),
                              )
                            ],
                    ),
                    child: Center(
                      child: quest.isCompleted
                          ? const Icon(Icons.check_rounded, color: Colors.white, size: 22)
                          : Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: quest.isUnlocked ? Colors.white : Colors.grey.shade500,
                              ),
                            ),
                    ),
                  ),
                  if (index < total - 1)
                    Container(
                      width: 4,
                      height: 25,
                      color: index < 2
                          ? AppColors.primary
                          : Colors.grey.shade300,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            
            // Quest Card Info
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: quest.isUnlocked ? Colors.white : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                  border: isActive
                      ? Border.all(color: AppColors.accent, width: 2)
                      : Border.all(color: Colors.transparent),
                  boxShadow: quest.isUnlocked
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            quest.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: quest.isUnlocked ? AppColors.textPrimaryLight : Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            quest.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: quest.isUnlocked ? AppColors.textSecondaryLight : Colors.grey.shade400,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!quest.isUnlocked)
                      Icon(Icons.lock_outline_rounded, color: Colors.grey.shade400)
                    else if (quest.isCompleted)
                      const Text('✅', style: TextStyle(fontSize: 18))
                    else
                      IconButton(
                        icon: const Icon(Icons.play_circle_filled_rounded, color: AppColors.accentDark, size: 30),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Starting sound quest: ${quest.title}!')),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuestNode {
  final String title;
  final String description;
  final bool isUnlocked;
  final bool isCompleted;

  _QuestNode(this.title, this.description, this.isUnlocked, this.isCompleted);
}
