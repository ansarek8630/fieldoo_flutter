import '../entities/player_profile.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repo);
  final ProfileRepository _repo;
  Future<PlayerProfile> call() => _repo.getProfile();
}
