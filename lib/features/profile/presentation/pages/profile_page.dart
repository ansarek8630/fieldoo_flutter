import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/locale_provider.dart';
import '../../../../core/extensions/context_x.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/photo_source_sheet.dart';
import '../../../../core/widgets/stat_card.dart';
import '../controllers/profile_controller.dart';
import '../widgets/profile_header.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _changePhoto(BuildContext context, WidgetRef ref) async {
    final camera = await showPhotoSourceSheet(context);
    if (camera == null || !context.mounted) return;
    final ok = await ref.read(profileControllerProvider.notifier).changePhoto(camera: camera);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n!.loadFailed)));
    }
  }

  Future<void> _signOut(BuildContext context) async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l!.signOutTitle),
        content: Text(l.signOutBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(
                minimumSize: const Size(96, 44), backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.signOut),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) context.go('/sign-in');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final profile = ref.watch(profileControllerProvider);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(title: Text(l!.profileTitle)),
      body: profile.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => ErrorView(onRetry: () => ref.invalidate(profileControllerProvider)),
        data: (p) => SingleChildScrollView(
          child: Column(children: [
            ProfileHeader(profile: p, onChangePhoto: () => _changePhoto(context, ref)),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(children: [
                Expanded(
                    child: StatCard(
                        value: NumberFormat.decimalPattern(locale).format(p.matchesPlayed),
                        label: l!.statMatches,
                        icon: Icons.sports_soccer)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                    child: StatCard(
                        value: NumberFormat.decimalPattern(locale).format(p.goals),
                        label: l.statGoals,
                        icon: Icons.emoji_events_outlined)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                    child: StatCard(
                        value: NumberFormat.percentPattern(locale).format(p.winRatePercent / 100),
                        label: l.statWinRate,
                        icon: Icons.trending_up)),
              ]),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(children: [
                ListTile(
                  leading: const Icon(Icons.language, color: AppColors.primary),
                  title: Text(l.languageSetting),
                  trailing: Text(l.language,
                      style: const TextStyle(
                          color: AppColors.primary, fontWeight: FontWeight.w700)),
                  onTap: () => ref.read(localeProvider.notifier).toggle(),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: AppColors.error),
                  title: Text(l.signOut, style: const TextStyle(color: AppColors.error)),
                  onTap: () => _signOut(context),
                ),
              ]),
            ),
            const SizedBox(height: AppSpacing.lg),
          ]),
        ),
      ),
    );
  }
}
