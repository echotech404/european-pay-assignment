import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import '../routes/app_routes.dart';

/// Lets the user pick English or French. The choice is saved into
/// AuthProvider so any screen in the app could read it later.
class LanguageSelectScreen extends StatefulWidget {
  const LanguageSelectScreen({super.key});

  @override
  State<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends State<LanguageSelectScreen> {
  // Default selection is English, matching the design.
  String _selected = 'English';

  // The "Continue" button only becomes active once the user has
  // actually tapped an option (even though English is pre-selected).
  bool _hasInteracted = false;

  final List<Map<String, String>> _languages = const [
    {'name': 'English', 'flag': '🇬🇧'},
    {'name': 'French', 'flag': '🇫🇷'},
  ];

  void _selectLanguage(String language) {
    setState(() {
      _selected = language;
      _hasInteracted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text(
                'Select Language',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              // The list of selectable language rows.
              ..._languages.map((lang) {
                final bool isSelected = _selected == lang['name'];
                return GestureDetector(
                  onTap: () => _selectLanguage(lang['name']!),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? AppColors.primaryNavy : AppColors.divider,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(lang['flag']!, style: const TextStyle(fontSize: 22)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            lang['name']!,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: AppColors.primaryNavy)
                        else
                          const Icon(Icons.circle_outlined, color: AppColors.divider),
                      ],
                    ),
                  ),
                );
              }),
              const Spacer(),
              PrimaryButton(
                label: 'Continue',
                // Disabled until the user actively taps a language.
                onPressed: _hasInteracted
                    ? () {
                        // Save the selection into the shared AuthProvider.
                        context.read<AuthProvider>().setLanguage(_selected);
                        Navigator.of(context).pushNamed(AppRoutes.signUp);
                      }
                    : null,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
