import '../entities/player_profile.dart';
import '../repositories/profile_repository.dart';

class UpdateProfilePhotoUseCase {
  const UpdateProfilePhotoUseCase(this._repo);
  final ProfileRepository _repo;
  Future<PlayerProfile> call(String path) => _repo.updatePhoto(path);
}
