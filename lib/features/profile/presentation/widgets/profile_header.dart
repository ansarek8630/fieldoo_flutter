import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/extensions/context_x.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/avatar_picker.dart';
import '../../domain/entities/player_profile.dart';
import 'player_position_x.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile, required this.onChangePhoto});
  final PlayerProfile profile;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      decoration: const BoxDecoration(
        color: AppColors.brandGreen,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(children: [
        AvatarPicker(imagePath: profile.photoPath, onTap: onChangePhoto, radius: 48),
        const SizedBox(height: 12),
        Text(profile.name,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.white, fontWeight: FontWeight.w800)),
        const SizedBox(height: 2),
        Text(profile.email, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 10),
        Chip(
          avatar: const Icon(Icons.sports_soccer, size: 16, color: AppColors.brandGreen),
          label: Text(profile.position.label(context)),
          backgroundColor: AppColors.white,
          side: BorderSide.none,
        ),
        Text(context.l10n!.memberSince(DateFormat.yMMM(locale).format(profile.memberSince)),
            style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    );
  }
}
