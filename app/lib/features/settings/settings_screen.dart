import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// Settings screen with accessibility options
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedFont = 'System Default';
  double _fontSize = 1.0;
  double _letterSpacing = 0.0;
  double _wordSpacing = 0.0;
  double _lineHeight = 1.5;
  String _selectedOverlay = 'None';
  bool _isDarkMode = false;
  double _ttsSpeed = 1.0;
  bool _hapticFeedback = true;
  bool _soundEffects = true;
  bool _backgroundMusic = false;
  String _selectedLanguage = 'Hindi';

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

                const Text(
                  'Settings ⚙️',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 24),

                // Profile section
                _buildProfileCard(),
                const SizedBox(height: 24),

                // Accessibility
                _buildSectionTitle('Accessibility'),
                const SizedBox(height: 12),
                _buildSettingCard([
                  _buildDropdownSetting(
                    'Font',
                    Icons.text_fields,
                    _selectedFont,
                    ['System Default', 'OpenDyslexic', 'Noto Sans', 'Noto Sans Devanagari'],
                    (v) => setState(() => _selectedFont = v ?? _selectedFont),
                  ),
                  _buildSliderSetting(
                    'Text Size',
                    Icons.format_size,
                    _fontSize,
                    0.8,
                    1.5,
                    (v) => setState(() => _fontSize = v),
                  ),
                  _buildSliderSetting(
                    'Letter Spacing',
                    Icons.space_bar,
                    _letterSpacing,
                    0,
                    4,
                    (v) => setState(() => _letterSpacing = v),
                  ),
                  _buildSliderSetting(
                    'Word Spacing',
                    Icons.wrap_text,
                    _wordSpacing,
                    0,
                    12,
                    (v) => setState(() => _wordSpacing = v),
                  ),
                  _buildSliderSetting(
                    'Line Height',
                    Icons.height,
                    _lineHeight,
                    1.2,
                    3.0,
                    (v) => setState(() => _lineHeight = v),
                  ),
                  _buildDropdownSetting(
                    'Color Overlay',
                    Icons.color_lens_outlined,
                    _selectedOverlay,
                    ['None', 'Cream', 'Blue', 'Green', 'Peach', 'Pink', 'Yellow'],
                    (v) => setState(() => _selectedOverlay = v ?? _selectedOverlay),
                  ),
                ]),
                const SizedBox(height: 24),

                // Display
                _buildSectionTitle('Display'),
                const SizedBox(height: 12),
                _buildSettingCard([
                  _buildSwitchSetting(
                    'Dark Mode',
                    Icons.dark_mode_outlined,
                    _isDarkMode,
                    (v) => setState(() => _isDarkMode = v),
                  ),
                ]),
                const SizedBox(height: 24),

                // Audio
                _buildSectionTitle('Audio'),
                const SizedBox(height: 12),
                _buildSettingCard([
                  _buildSliderSetting(
                    'TTS Speed',
                    Icons.speed,
                    _ttsSpeed,
                    0.5,
                    2.0,
                    (v) => setState(() => _ttsSpeed = v),
                  ),
                  _buildSwitchSetting(
                    'Sound Effects',
                    Icons.music_note_outlined,
                    _soundEffects,
                    (v) => setState(() => _soundEffects = v),
                  ),
                  _buildSwitchSetting(
                    'Background Music',
                    Icons.queue_music,
                    _backgroundMusic,
                    (v) => setState(() => _backgroundMusic = v),
                  ),
                  _buildSwitchSetting(
                    'Haptic Feedback',
                    Icons.vibration,
                    _hapticFeedback,
                    (v) => setState(() => _hapticFeedback = v),
                  ),
                ]),
                const SizedBox(height: 24),

                // Language
                _buildSectionTitle('Language'),
                const SizedBox(height: 12),
                _buildSettingCard([
                  _buildDropdownSetting(
                    'App Language',
                    Icons.language,
                    _selectedLanguage,
                    AppLanguage.values.map((l) => l.englishName).toList(),
                    (v) => setState(() => _selectedLanguage = v ?? _selectedLanguage),
                  ),
                ]),
                const SizedBox(height: 24),

                // About
                _buildSectionTitle('About'),
                const SizedBox(height: 12),
                _buildSettingCard([
                  _buildNavigationSetting('About AksharSaathi', Icons.info_outline),
                  _buildNavigationSetting('Privacy Policy', Icons.privacy_tip_outlined),
                  _buildNavigationSetting('Terms of Service', Icons.description_outlined),
                  _buildNavigationSetting('Help & Support', Icons.help_outline),
                ]),
                const SizedBox(height: 24),

                // Sign out
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      side: const BorderSide(color: AppColors.error),
                      foregroundColor: AppColors.error,
                    ),
                    child: const Text(
                      'Sign Out',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'AksharSaathi v1.0.0',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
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
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🦉', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Champion',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'champion@example.com',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.edit_outlined,
              size: 20,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildSettingCard(List<Widget> children) {
    return Container(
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
        children: children.asMap().entries.map((entry) {
          final isLast = entry.key == children.length - 1;
          return Column(
            children: [
              entry.value,
              if (!isLast)
                Divider(
                  height: 1,
                  indent: 56,
                  color: Colors.grey.shade100,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDropdownSetting(
    String label,
    IconData icon,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          DropdownButton<String>(
            value: value,
            underline: const SizedBox(),
            items: options.map((o) {
              return DropdownMenuItem(value: o, child: Text(o, style: const TextStyle(fontSize: 13)));
            }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildSliderSetting(
    String label,
    IconData icon,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 16),
          Text(
            label,
            style: const TextStyle(fontSize: 15),
          ),
          const Spacer(),
          SizedBox(
            width: 120,
            child: Slider(
              value: value,
              min: min,
              max: max,
              activeColor: AppColors.primary,
              onChanged: onChanged,
            ),
          ),
          SizedBox(
            width: 32,
            child: Text(
              value.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondaryLight,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchSetting(
    String label,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          Switch(
            value: value,
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationSetting(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
