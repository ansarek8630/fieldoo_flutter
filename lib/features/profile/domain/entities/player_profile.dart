enum PlayerPosition { goalkeeper, defender, midfielder, forward }

class PlayerProfile {
  const PlayerProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.position,
    required this.matchesPlayed,
    required this.goals,
    required this.matchesWon,
    required this.memberSince,
    this.photoPath,
  });
  final String id;
  final String name;
  final String email;
  final PlayerPosition position;
  final int matchesPlayed;
  final int goals;
  final int matchesWon;
  final DateTime memberSince;
  final String? photoPath;

  /// Whole-number percentage; 0 when no matches were played.
  int get winRatePercent =>
      matchesPlayed == 0 ? 0 : (matchesWon * 100 / matchesPlayed).round();

  PlayerProfile copyWith({String? photoPath}) => PlayerProfile(
        id: id,
        name: name,
        email: email,
        position: position,
        matchesPlayed: matchesPlayed,
        goals: goals,
        matchesWon: matchesWon,
        memberSince: memberSince,
        photoPath: photoPath ?? this.photoPath,
      );
}
