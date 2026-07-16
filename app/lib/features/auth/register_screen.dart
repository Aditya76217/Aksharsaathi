import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

/// Registration screen with Student / Teacher sign up and AI Allocation
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();
  final _gradeController = TextEditingController();
  
  // Teacher inputs
  final _phoneController = TextEditingController();
  final _specializationController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;
  String _selectedRole = 'student'; // 'student' or 'teacher'
  String _preferredLanguage = 'Hindi';

  // Allocation overlay state
  bool _isAllocating = false;
  double _allocationProgress = 0.0;
  String _allocationStatus = '';
  Map<String, String>? _matchedTeacher;

  final List<Map<String, String>> _mockTeachers = [
    { 'name': 'Ms. Priya Sharma', 'avatar': '👩‍🏫', 'languages': 'Hindi & English', 'spec': 'Dyslexia Support & Cognitive Reading' },
    { 'name': 'Mr. Rajesh Kumar', 'avatar': '👨‍🏫', 'languages': 'Hindi & Marathi', 'spec': 'Speech Therapy & Sound Articulation' },
    { 'name': 'Mrs. Ananya Sen', 'avatar': '👩‍🏫', 'languages': 'Bengali & English', 'spec': 'Phonics Instruction & Visual Learning' },
    { 'name': 'Mr. Vikram Pillai', 'avatar': '👨‍🏫', 'languages': 'Tamil & English', 'spec': 'Linguistic Accent Training' },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _gradeController.dispose();
    _phoneController.dispose();
    _specializationController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_selectedRole == 'teacher') {
      setState(() => _isLoading = true);
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (mounted) {
          setState(() => _isLoading = false);
          context.goNamed('teacher-dashboard');
        }
      });
      return;
    }

    // Student -> Launch AI Allocation process
    setState(() {
      _isAllocating = true;
      _allocationProgress = 0.0;
      _allocationStatus = 'Initializing Allocation System...';
    });

    // Step 1: Analyze profile
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _allocationProgress = 0.35;
          _allocationStatus = 'Analyzing Age group & Preferred Language...';
        });
      }
    });

    // Step 2: Scan teachers
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) {
        setState(() {
          _allocationProgress = 0.70;
          _allocationStatus = 'Matching dyslexia specialists...';
        });
      }
    });

    // Step 3: Conclude matching
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        // Select matched teacher
        var teacher = _mockTeachers[0]; // Priya Sharma
        if (_preferredLanguage == 'Bengali') {
          teacher = _mockTeachers[2];
        } else if (_preferredLanguage == 'Marathi') {
          teacher = _mockTeachers[1];
        } else if (_preferredLanguage == 'Tamil') {
          teacher = _mockTeachers[3];
        }

        setState(() {
          _allocationProgress = 1.0;
          _allocationStatus = 'Allocated Matched Teacher successfully!';
          _matchedTeacher = teacher;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradientLight,
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),

                    // Back Button
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => context.pop(),
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.arrow_back_rounded),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    const Text(
                      'Create Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Join AksharSaathi and start learning!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Role Card Selector (Student / Teacher only)
                    Row(
                      children: [
                        _buildRoleCard('student', '👦', 'Student'),
                        const SizedBox(width: 16),
                        _buildRoleCard('teacher', '👩‍🏫', 'Teacher'),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Common Inputs
                    _buildTextField(
                      controller: _nameController,
                      label: 'Full Name',
                      hint: 'Enter your full name',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: _emailController,
                      label: 'Email Address',
                      hint: 'champion@aksharsaathi.com',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: _passwordController,
                      label: 'Password',
                      hint: 'Create password (min 6 chars)',
                      icon: Icons.lock_outline,
                      obscure: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Student Specific Fields
                    if (_selectedRole == 'student') ...[
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _ageController,
                              label: 'Age',
                              hint: 'e.g., 8',
                              icon: Icons.calendar_today_outlined,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              controller: _gradeController,
                              label: 'Grade',
                              hint: 'e.g., 3rd',
                              icon: Icons.school_outlined,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Preferred Language Dropdown
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade200, width: 2),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _preferredLanguage,
                            isExpanded: true,
                            icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
                            style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight, fontSize: 15),
                            items: <String>['Hindi', 'Bengali', 'Marathi', 'Tamil', 'English']
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() => _preferredLanguage = newValue);
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Teacher Specific Fields
                    if (_selectedRole == 'teacher') ...[
                      _buildTextField(
                        controller: _phoneController,
                        label: 'Phone Number',
                        hint: '+91 XXXXX XXXXX',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _specializationController,
                        label: 'Specialization',
                        hint: 'e.g., Dyslexia Specialist, Phonics',
                        icon: Icons.bookmark_added_outlined,
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Playful Submit Button
                    Container(
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: (_selectedRole == 'student' ? AppColors.primaryDark : AppColors.levelPurple.withValues(alpha: 0.8)),
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: FilledButton(
                        onPressed: _isLoading ? null : _handleRegister,
                        style: FilledButton.styleFrom(
                          backgroundColor: _selectedRole == 'student' ? AppColors.primary : AppColors.levelPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: const Text(
                          'REGISTER →',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Login screen helper
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already registered? ',
                          style: TextStyle(color: AppColors.textSecondaryLight, fontWeight: FontWeight.w500),
                        ),
                        GestureDetector(
                          onTap: () => context.goNamed('login'),
                          child: const Text(
                            'Sign In',
                            style: TextStyle(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),

          // INTERACTIVE AI TEACHER ALLOCATION WIDGET OVERLAY
          if (_isAllocating)
            Container(
              color: Colors.black.withValues(alpha: 0.8),
              alignment: Alignment.center,
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                elevation: 10,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_matchedTeacher == null) ...[
                        const Text(
                          '🧠 AI Allocation System',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Finding you the most suitable personal teacher based on your profile...',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textSecondaryLight),
                        ),
                        const SizedBox(height: 24),
                        
                        // Progress bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: _allocationProgress,
                            minHeight: 12,
                            backgroundColor: Colors.grey.shade100,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _allocationStatus,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimaryLight),
                        ),
                      ] else ...[
                        const Text(
                          '🎉 Teacher Matched! 🎉',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'You have been matched with a learning guide!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textSecondaryLight),
                        ),
                        const SizedBox(height: 24),

                        // Assigned Teacher Card representation
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.green.withValues(alpha: 0.3), width: 2),
                          ),
                          child: Row(
                            children: [
                              Text(
                                _matchedTeacher!['avatar']!,
                                style: const TextStyle(fontSize: 40),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _matchedTeacher!['name']!,
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimaryLight),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Languages: ${_matchedTeacher!['languages']!}',
                                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondaryLight),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _matchedTeacher!['spec']!,
                                      style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: AppColors.textSecondaryLight),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Start journey button
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: () {
                              setState(() => _isAllocating = false);
                              context.goNamed('home');
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            child: const Text('START ADVENTURE →', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        )
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRoleCard(String role, String emoji, String label) {
    final isSelected = _selectedRole == role;
    final activeColor = role == 'student' ? AppColors.primary : AppColors.levelPurple;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected ? activeColor.withValues(alpha: 0.1) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? activeColor : Colors.grey.shade200,
              width: 2.5,
            ),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? activeColor : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscure = false,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: const TextStyle(fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade200, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade100, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
