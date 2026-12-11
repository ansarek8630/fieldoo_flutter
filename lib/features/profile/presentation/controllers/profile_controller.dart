import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/image_picker_service.dart';
import '../../domain/entities/player_profile.dart';
import '../providers/profile_providers.dart';

class ProfileController extends AsyncNotifier<PlayerProfile> {
  @override
  Future<PlayerProfile> build() => ref.watch(getProfileUseCaseProvider).call();

  /// Picks a photo and uploads it. Failures keep the current profile on screen.
  Future<bool> changePhoto({required bool camera}) async {
    final current = state.valueOrNull;
    try {
      final path = await ref.read(imagePickerServiceProvider).pick(camera: camera);
      if (path == null) return true; // user cancelled - not an error
      final updated = await ref.read(updateProfilePhotoUseCaseProvider).call(path);
      state = AsyncData(updated);
      return true;
    } catch (_) {
      if (current != null) state = AsyncData(current);
      return false;
    }
  }
}

final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, PlayerProfile>(ProfileController.new);
