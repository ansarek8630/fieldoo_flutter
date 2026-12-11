import '../../domain/entities/player_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote);
  final ProfileRemoteDataSource _remote;

  @override
  Future<PlayerProfile> getProfile() => _remote.fetchProfile();

  @override
  Future<PlayerProfile> updatePhoto(String path) => _remote.uploadPhoto(path);
}
