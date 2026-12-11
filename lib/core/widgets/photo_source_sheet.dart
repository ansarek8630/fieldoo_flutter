import 'package:flutter/material.dart';
import '../extensions/context_x.dart';

/// Bottom sheet to choose a photo source. Returns true = camera, false = gallery,
/// null = dismissed.
Future<bool?> showPhotoSourceSheet(BuildContext context) {
  final l10n = context.l10n;
  return showModalBottomSheet<bool>(
    context: context,
    builder: (ctx) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
          leading: const Icon(Icons.photo_camera_outlined),
          title: Text(l10n!.takePhoto),
          onTap: () => Navigator.pop(ctx, true),
        ),
        ListTile(
          leading: const Icon(Icons.photo_library_outlined),
          title: Text(l10n.chooseGallery),
          onTap: () => Navigator.pop(ctx, false),
        ),
      ]),
    ),
  );
}
