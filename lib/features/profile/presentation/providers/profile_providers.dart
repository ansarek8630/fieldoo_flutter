import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/profile_remote_data_source.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_photo_usecase.dart';

// DI graph: datasource -> repository -> usecases
final profileRemoteDataSourceProvider =
    Provider<ProfileRemoteDataSource>((ref) => FakeProfileRemoteDataSource());
final profileRepositoryProvider = Provider<ProfileRepository>(
    (ref) => ProfileRepositoryImpl(ref.watch(profileRemoteDataSourceProvider)));
final getProfileUseCaseProvider = Provider<GetProfileUseCase>(
    (ref) => GetProfileUseCase(ref.watch(profileRepositoryProvider)));
final updateProfilePhotoUseCaseProvider = Provider<UpdateProfilePhotoUseCase>(
    (ref) => UpdateProfilePhotoUseCase(ref.watch(profileRepositoryProvider)));
