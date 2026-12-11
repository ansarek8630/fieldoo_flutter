import '../../domain/entities/player_profile.dart';

abstract interface class ProfileRemoteDataSource {
  Future<PlayerProfile> fetchProfile();
  Future<PlayerProfile> uploadPhoto(String path);
}

/// In-memory fake. Wired to the signed-in user once real auth/session exists.
class FakeProfileRemoteDataSource implements ProfileRemoteDataSource {
  PlayerProfile _profile = PlayerProfile(
    id: 'u1',
    name: 'Yusuf Ali',
    email: 'yusuf@example.com',
    position: PlayerPosition.midfielder,
    matchesPlayed: 24,
    goals: 11,
    matchesWon: 15,
    memberSince: DateTime(2026, 3, 1),
  );

  @override
  Future<PlayerProfile> fetchProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return _profile;
  }

  @override
  Future<PlayerProfile> uploadPhoto(String path) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return _profile = _profile.copyWith(photoPath: path);
  }
}
