import 'package:flutter/material.dart';
import '../../../../core/extensions/context_x.dart';
import '../../domain/entities/player_profile.dart';

extension PlayerPositionX on PlayerPosition {
  String label(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      PlayerPosition.goalkeeper => l!.positionGoalkeeper,
      PlayerPosition.defender => l!.positionDefender,
      PlayerPosition.midfielder => l!.positionMidfielder,
      PlayerPosition.forward => l!.positionForward,
    };
  }
}
