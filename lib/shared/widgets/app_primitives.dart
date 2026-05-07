import 'package:flutter/material.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/models/finance_summary.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';

bool isDarkMode(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

BoxDecoration pageDecoration(BuildContext context) {
  if (isDarkMode(context)) {
    return const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF0B100F), Color(0xFF121917)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    );
  }

  return const BoxDecoration(
    gradient: LinearGradient(
      colors: [Color(0xFFFFFCF8), Color(0xFFF5EFE8), Color(0xFFEEF6F2)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );
}

Color panelColor(BuildContext context) =>
    isDarkMode(context) ? const Color(0xFF18201D) : AppColors.paperElevated;

Color panelAltColor(BuildContext context) =>
    isDarkMode(context) ? const Color(0xFF22302B) : AppColors.softSurface;

class AppCanvas extends StatelessWidget {
  const AppCanvas({
    required this.title,
    required this.subtitle,
    required this.profileName,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final String profileName;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: pageDecoration(context),
      child: Stack(
        children: [
          const Positioned.fill(child: AppAmbientBackground()),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 132),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              subtitle.toUpperCase(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurface.withValues(
                                  alpha: 0.55,
                                ),
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(title, style: theme.textTheme.headlineLarge),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.deepTeal,
                        child: Text(
                          initialsFor(profileName),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  child,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppAmbientBackground extends StatelessWidget {
  const AppAmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkMode(context);
    final orbOne = isDark ? const Color(0x553B8A78) : const Color(0x66BEEBE7);
    final orbTwo = isDark ? const Color(0x44EA6A45) : const Color(0x44FFD9CF);
    final orbThree = isDark ? const Color(0x444F73B0) : const Color(0x44DCEAFF);

    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(seconds: 7),
        curve: Curves.easeInOut,
        builder: (context, value, _) {
          final offset = (value - 0.5) * 36;
          return Stack(
            children: [
              Positioned(
                top: 28 + offset,
                right: -38,
                child: DecorativeOrb(size: 190, color: orbOne),
              ),
              Positioned(
                top: 180 - offset,
                left: -34,
                child: DecorativeOrb(size: 160, color: orbTwo),
              ),
              Positioned(
                bottom: 130 + offset,
                right: 16,
                child: DecorativeOrb(size: 128, color: orbThree),
              ),
              Positioned(
                bottom: 300 - offset,
                left: 70,
                child: DecorativeOrb(
                  size: 56,
                  color: orbOne.withValues(alpha: 0.55),
                ),
              ),
              Positioned(
                top: 96 - offset * 0.28,
                right: 58,
                child: AmbientRing(
                  size: 88,
                  color: orbOne.withValues(alpha: 0.24),
                  delayFactor: 0.0,
                ),
              ),
              Positioned(
                top: 356 + offset * 0.18,
                left: 42,
                child: AmbientRing(
                  size: 64,
                  color: orbThree.withValues(alpha: 0.2),
                  delayFactor: 0.35,
                ),
              ),
              Positioned(
                bottom: 206 - offset * 0.14,
                right: 94,
                child: AmbientRing(
                  size: 52,
                  color: orbTwo.withValues(alpha: 0.18),
                  delayFactor: 0.6,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class PageBackdrop extends StatelessWidget {
  const PageBackdrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: pageDecoration(context),
      child: Stack(
        children: [
          const Positioned.fill(child: AppAmbientBackground()),
          child,
        ],
      ),
    );
  }
}

class SectionPanel extends StatelessWidget {
  const SectionPanel({
    required this.child,
    this.padding = const EdgeInsets.all(22),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: panelColor(context),
        borderRadius: BorderRadius.circular(30),
      ),
      child: child,
    );
  }
}

class MetaLine extends StatelessWidget {
  const MetaLine({required this.icon, required this.label, super.key});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
        ),
      ],
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.controller,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }
}

class AuthSurface extends StatelessWidget {
  const AuthSurface({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: panelColor(context).withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
      ),
      child: child,
    );
  }
}

class AuthSectionLabel extends StatelessWidget {
  const AuthSectionLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        letterSpacing: 1.1,
        fontWeight: FontWeight.w800,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.58),
      ),
    );
  }
}

class BadgePill extends StatelessWidget {
  const BadgePill({
    required this.label,
    required this.color,
    required this.foreground,
    super.key,
  });

  final String label;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class AuthOptionButton extends StatelessWidget {
  const AuthOptionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.highlight = false,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final String? subtitle;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: highlight ? AppColors.mint : panelColor(context),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: highlight
                ? Colors.transparent
                : Theme.of(context).colorScheme.onSurface.withValues(
                    alpha: isDarkMode(context) ? 0.08 : 0.06,
                  ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: highlight
                    ? Colors.white.withValues(alpha: 0.7)
                    : panelAltColor(context),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.deepTeal),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.titleMedium),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.7),
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class GoogleMark extends StatelessWidget {
  const GoogleMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          'G',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: const Color(0xFF4285F4),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class SegmentButton extends StatelessWidget {
  const SegmentButton({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color : panelAltColor(context),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(label, style: Theme.of(context).textTheme.labelLarge),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    required this.label,
    required this.icon,
    required this.onTap,
    this.active = false,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: active ? AppColors.coralSoft : panelColor(context),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            const SizedBox(width: 10),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class FilterChipCard extends StatelessWidget {
  const FilterChipCard({
    required this.label,
    required this.onTap,
    this.active = false,
    super.key,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: active ? AppColors.deepTeal : panelColor(context),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: active
                ? Colors.white
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    required this.entry,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final TransactionEntry entry;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final amountColor = entry.isIncome ? AppColors.deepTeal : AppColors.coral;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: entry.isIncome
            ? (isDarkMode(context) ? const Color(0xFF1B3B35) : AppColors.mint)
            : panelColor(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color:
                  (isDarkMode(context) ? const Color(0xFF24342F) : Colors.white)
                      .withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(entry.icon, color: amountColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${context.strings.categoryLabel(entry.category)} - ${formatShortDateLabel(entry.date, languageCode: context.strings.languageCode)}',
                ),
                const SizedBox(height: 4),
                Text(context.strings.accountLabel(entry.accountLabel)),
                if (entry.note.trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    entry.note,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${entry.isIncome ? '+' : '-'}${formatCurrency(entry.amount)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: amountColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (onEdit != null || onDelete != null) ...[
                const SizedBox(height: 10),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (onEdit != null)
                      _TileActionButton(
                        icon: Icons.edit_rounded,
                        onTap: onEdit!,
                      ),
                    if (onEdit != null && onDelete != null)
                      const SizedBox(width: 8),
                    if (onDelete != null)
                      _TileActionButton(
                        icon: Icons.delete_outline_rounded,
                        onTap: onDelete!,
                        isDanger: true,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TileActionButton extends StatelessWidget {
  const _TileActionButton({
    required this.icon,
    required this.onTap,
    this.isDanger = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: isDanger ? const Color(0xFFFFE1D7) : panelAltColor(context),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isDanger ? AppColors.coral : AppColors.deepTeal,
        ),
      ),
    );
  }
}

Future<TransactionEntry?> showTransactionEditorSheet({
  required BuildContext context,
  required TransactionEntry entry,
}) async {
  return showModalBottomSheet<TransactionEntry>(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return _TransactionEditorSheet(entry: entry);
    },
  );
}

class _TransactionEditorSheet extends StatefulWidget {
  const _TransactionEditorSheet({required this.entry});

  final TransactionEntry entry;

  @override
  State<_TransactionEditorSheet> createState() => _TransactionEditorSheetState();
}

class _TransactionEditorSheetState extends State<_TransactionEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry.title);
    _amountController = TextEditingController(
      text: widget.entry.amount.toString(),
    );
    _noteController = TextEditingController(text: widget.entry.note);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_isSaving) {
      return;
    }

    final parsedTitle = _titleController.text.trim();
    final normalizedAmount = _amountController.text.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );
    final parsedAmount = int.tryParse(normalizedAmount);

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid || parsedAmount == null || parsedAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.strings.tr('common_complete_title_amount')),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final updatedEntry = widget.entry.copyWith(
      title: parsedTitle,
      amount: parsedAmount,
      note: _noteController.text.trim(),
    );

    FocusScope.of(context).unfocus();
    if (mounted) {
      Navigator.of(context).pop(updatedEntry);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.tr('common_edit_transaction'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: context.strings.tr('common_transaction_title'),
                  prefixIcon: const Icon(Icons.edit_note_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  final normalizedAmount = (value ?? '').replaceAll(
                    RegExp(r'[^0-9]'),
                    '',
                  );
                  final parsedAmount = int.tryParse(normalizedAmount);
                  if (parsedAmount == null || parsedAmount <= 0) {
                    return '';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: context.strings.tr('common_amount'),
                  prefixIcon: const Icon(Icons.payments_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _handleSave(),
                decoration: InputDecoration(
                  labelText: context.strings.tr('common_note'),
                  prefixIcon: const Icon(Icons.notes_rounded),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _isSaving ? null : _handleSave,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                ),
                child: Text(context.strings.tr('common_save_changes')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BalanceHeroCard extends StatelessWidget {
  const BalanceHeroCard({required this.summary, super.key});

  final FinanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final hasAnyValue =
        summary.totalIncome > 0 ||
        summary.totalExpense > 0 ||
        summary.balance > 0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [AppColors.deepTeal, Color(0xFF0E5D50)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.strings.tr('common_available_balance'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasAnyValue
                ? formatCurrency(summary.balance)
                : context.strings.tr('common_no_balance'),
            style: Theme.of(
              context,
            ).textTheme.displayMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SummaryChip(
                  label: context.strings.tr('common_income_this_month'),
                  value: hasAnyValue
                      ? formatCurrency(summary.totalIncome)
                      : context.strings.tr('common_no_data'),
                  background: AppColors.mint.withValues(alpha: 0.18),
                  foreground: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryChip(
                  label: context.strings.tr('common_expense_this_month'),
                  value: hasAnyValue
                      ? formatCurrency(summary.totalExpense)
                      : context.strings.tr('common_no_data'),
                  background: Colors.white.withValues(alpha: 0.12),
                  foreground: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SummaryChip extends StatelessWidget {
  const SummaryChip({
    required this.label,
    required this.value,
    required this.background,
    required this.foreground,
    super.key,
  });

  final String label;
  final String value;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: foreground.withValues(alpha: 0.74),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.title,
    required this.actionLabel,
    required this.onTap,
    super.key,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}

class HeroPanel extends StatelessWidget {
  const HeroPanel({this.compact = false, super.key});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact ? 180 : 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: const LinearGradient(
          colors: [AppColors.deepTeal, Color(0xFF2D7A6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 24,
            right: 20,
            child: DecorativeOrb(
              size: compact ? 60 : 88,
              color: AppColors.coral.withValues(alpha: 0.92),
            ),
          ),
          Positioned(
            left: 22,
            bottom: 24,
            child: DecorativeOrb(
              size: compact ? 82 : 116,
              color: AppColors.mint.withValues(alpha: 0.78),
            ),
          ),
          Positioned(
            right: 24,
            bottom: 32,
            child: _HeroPulseCard(compact: compact),
          ),
        ],
      ),
    );
  }
}

class _HeroPulseCard extends StatelessWidget {
  const _HeroPulseCard({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: compact ? 132 : 154,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.show_chart_rounded, color: Colors.white, size: 28),
          const SizedBox(height: 16),
          Text(
            context.strings.tr('common_stable'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            context.strings.tr('common_cash_flow_this_month'),
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class DecorativeOrb extends StatelessWidget {
  const DecorativeOrb({required this.size, required this.color, super.key});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class AmbientRing extends StatelessWidget {
  const AmbientRing({
    required this.size,
    required this.color,
    required this.delayFactor,
    super.key,
  });

  final double size;
  final Color color;
  final double delayFactor;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(seconds: 6),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        final wave = ((value + delayFactor) % 1);
        final floatY = (wave - 0.5) * 10;
        final scale = 0.96 + (0.05 * (1 - (wave - 0.5).abs() * 2));

        return Transform.translate(
          offset: Offset(0, floatY),
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.22),
              blurRadius: 22,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
