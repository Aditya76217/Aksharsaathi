import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Highly gamified rewards page featuring levels, collectible badges, and mascot shop
class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  int _coins = 120;
  String? _equippedAccessory;

  final List<Map<String, dynamic>> _badgeList = [
    {'emoji': '🌟', 'title': 'First Steps', 'desc': 'Complete first lesson', 'unlocked': true},
    {'emoji': '🔥', 'title': 'On Fire!', 'desc': '3-day streak', 'unlocked': true},
    {'emoji': '📖', 'title': 'Bookworm', 'desc': 'Read 5 stories', 'unlocked': true},
    {'emoji': '🎯', 'title': 'Sharp Eye', 'desc': '90% accuracy', 'unlocked': true},
    {'emoji': '✍️', 'title': 'Writer', 'desc': 'Trace 10 letters', 'unlocked': false},
    {'emoji': '🗣️', 'title': 'Speaker', 'desc': 'Complete phonics', 'unlocked': false},
  ];

  final List<Map<String, dynamic>> _shopItems = [
    {'emoji': '🧙', 'name': 'Wizard Hat', 'cost': 50, 'desc': 'Unlocks magic reading powers'},
    {'emoji': '😎', 'name': 'Cool Glasses', 'cost': 80, 'desc': 'Super slick look for the owl'},
    {'emoji': '🕵️', 'name': 'Detective Cap', 'cost': 100, 'desc': 'Solve matra mysteries easily'},
  ];

  void _openAccessoryShop() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setShopState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Row(
                children: [
                  const Text('🛍️ Owl Mascot Shop'),
                  const Spacer(),
                  Text('🪙 $_coins', style: const TextStyle(color: AppColors.xpGold, fontSize: 16)),
                ],
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Spend coins earned from phonics games to dress up your owl companion!',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondaryLight),
                    ),
                    const SizedBox(height: 16),
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _shopItems.length,
                        separatorBuilder: (context, index) => const Divider(),
                        itemBuilder: (context, index) {
                          final item = _shopItems[index];
                          final int cost = item['cost'];
                          final bool isOwned = _equippedAccessory == item['name'];

                          return ListTile(
                            leading: Text(item['emoji'], style: const TextStyle(fontSize: 32)),
                            title: Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(item['desc'], style: const TextStyle(fontSize: 11)),
                            trailing: isOwned
                                ? const Text('Equipped', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))
                                : FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                    ),
                                    onPressed: _coins >= cost
                                        ? () {
                                            setState(() {
                                              _coins -= cost;
                                              _equippedAccessory = item['name'];
                                            });
                                            setShopState(() {}); // rebuild shop
                                            Navigator.pop(context);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Equipped ${item['name']}! 🦉')),
                                            );
                                          }
                                        : null,
                                    child: Text('Buy: $cost 🪙', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                  ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showBadgeDetail(Map<String, dynamic> badge) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(badge['emoji'], style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            Text(badge['title'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              badge['desc'],
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondaryLight),
            ),
            const SizedBox(height: 16),
            Text(
              badge['unlocked'] ? 'Status: Unlocked! 🏆' : 'Status: Locked 🔒',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: badge['unlocked'] ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0F4F8), Color(0xFFE8EEF5)],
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

                const Text(
                  'Rewards Guild 🏆',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Check milestones and buy outfits for your mascot!',
                  style: TextStyle(
                    color: AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),

                // Level Card
                _buildLevelCard(),
                const SizedBox(height: 24),

                // Streak Calendar
                _buildMascotPanel(),
                const SizedBox(height: 24),

                // Badges section
                const Text(
                  'Collectible Badges',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 16),
                _buildBadgesGrid(),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLevelCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.sunsetGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.xpGold.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Level badge
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.5),
                width: 3,
              ),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '5',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'LEVEL',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reading Explorer',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '1,250 / 2,500 XP',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.5,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '1,250 XP to Level 6',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMascotPanel() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: 70,
                height: 70,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.backgroundLight, borderRadius: BorderRadius.circular(16)),
                child: const Text('🦉', style: TextStyle(fontSize: 44)),
              ),
              if (_equippedAccessory != null)
                Positioned(
                  top: -15,
                  child: Text(
                    _equippedAccessory == 'Wizard Hat'
                        ? '🧙'
                        : _equippedAccessory == 'Cool Glasses'
                            ? '😎'
                            : '🕵️',
                    style: const TextStyle(fontSize: 26),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Akshar the Owl', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(
                  _equippedAccessory == null
                      ? 'No accessories equipped'
                      : 'Equipped: $_equippedAccessory',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondaryLight, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: _openAccessoryShop,
            style: IconButton.styleFrom(backgroundColor: AppColors.accent.withValues(alpha: 0.1)),
            icon: const Icon(Icons.shopping_bag_rounded, color: AppColors.accentDark),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _badgeList.length,
      itemBuilder: (context, index) {
        final badge = _badgeList[index];
        final bool unlocked = badge['unlocked'] as bool;

        return GestureDetector(
          onTap: () => _showBadgeDetail(badge),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: unlocked ? Colors.white : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: unlocked ? AppColors.xpGold.withValues(alpha: 0.3) : Colors.transparent,
                width: 1.5,
              ),
              boxShadow: unlocked
                  ? [
                      BoxShadow(
                        color: AppColors.xpGold.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: unlocked ? 1.0 : 0.4,
                  child: Text(badge['emoji'] as String, style: const TextStyle(fontSize: 34)),
                ),
                const SizedBox(height: 8),
                Text(
                  badge['title'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: unlocked ? AppColors.textPrimaryLight : Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (!unlocked) ...[
                      Icon(Icons.lock_outline_rounded, size: 10, color: Colors.grey.shade400),
                      const SizedBox(width: 2),
                    ],
                    Text(
                      unlocked ? 'Unlocked' : 'Locked',
                      style: TextStyle(
                        fontSize: 9,
                        color: unlocked ? Colors.green : Colors.grey.shade400,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
