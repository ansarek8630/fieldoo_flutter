import '../entities/player_profile.dart';

abstract interface class ProfileRepository {
  Future<PlayerProfile> getProfile();
  Future<PlayerProfile> updatePhoto(String path);
}
