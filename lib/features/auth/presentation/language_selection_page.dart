import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class LanguageSelectionPage extends ConsumerStatefulWidget {
  const LanguageSelectionPage({super.key});

  @override
  ConsumerState<LanguageSelectionPage> createState() =>
      _LanguageSelectionPageState();
}

class _LanguageSelectionPageState
    extends ConsumerState<LanguageSelectionPage> {
  String _selectedLanguage = 'id';

  static const _languageOptions = [
    ('id', 'Bahasa Indonesia', 'Indonesia'),
    ('en', 'English', 'International'),
    ('ms', 'Bahasa Melayu', 'Malaysia'),
    ('es', 'Espanol', 'Latino'),
    ('fr', 'Francais', 'Europe'),
    ('de', 'Deutsch', 'Europe'),
    ('ar', 'Arabic', 'Middle East'),
    ('hi', 'Hindi', 'India'),
    ('ja', 'Japanese', 'Japan'),
    ('ko', 'Korean', 'Korea'),
    ('zh', 'Chinese', 'Mandarin'),
    ('th', 'Thai', 'Thailand'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: pageDecoration(context),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeroPanel(compact: true),
                const SizedBox(height: 24),
                Text(
                  'Pilih bahasa',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Pilih bahasa utama sebelum masuk ke aplikasi.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: SectionPanel(
                    padding: const EdgeInsets.all(18),
                    child: ListView.separated(
                      itemCount: _languageOptions.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = _languageOptions[index];
                        final selected = _selectedLanguage == item.$1;
                        return _LanguageRow(
                          code: item.$1.toUpperCase(),
                          title: item.$2,
                          subtitle: item.$3,
                          selected: selected,
                          onTap: () {
                            setState(() {
                              _selectedLanguage = item.$1;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    ref
                        .read(appStateProvider.notifier)
                        .selectLanguage(_selectedLanguage == 'id' ? 'id' : 'en');
                  },
                  icon: const Icon(Icons.language_rounded),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(58),
                  ),
                  label: const Text('Lanjut ke login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String code;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? panelAltColor(context) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.16)
                : Theme.of(context).colorScheme.outline.withValues(alpha: 0.16),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: panelColor(context),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                code,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.34),
            ),
          ],
        ),
      ),
    );
  }
}
