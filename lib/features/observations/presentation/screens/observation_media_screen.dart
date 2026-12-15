import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/presentation/cubit/cubit.dart';

/// Lists an observation's photos and lets the field crew attach a new
/// one (gallery or camera, via `image_picker`) through the 2-phase
/// presigned-upload flow (`ObservationsRepository.attachMedia`).
class ObservationMediaScreen extends StatefulWidget {
  const ObservationMediaScreen({super.key, required this.observationServerId});

  final String observationServerId;

  @override
  State<ObservationMediaScreen> createState() => _ObservationMediaScreenState();
}

class _ObservationMediaScreenState extends State<ObservationMediaScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(getIt<ObservationMediaCubit>().load(widget.observationServerId));
  }

  Future<void> _pickAndAttach(BuildContext context, ImageSource source) async {
    Navigator.of(context).pop();
    final picked = await ImagePicker().pickImage(source: source);
    if (picked == null) return;

    final sizeBytes = await picked.length();
    unawaited(
      getIt<ObservationMediaCubit>().attachMedia(
        observationServerId: widget.observationServerId,
        localFilePath: picked.path,
        mimeType: picked.mimeType ?? 'image/jpeg',
        sizeBytes: sizeBytes,
      ),
    );
  }

  Future<void> _showSourcePicker(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.l10n.observationTakePhoto),
              onTap: () => _pickAndAttach(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.l10n.observationChooseFromGallery),
              onTap: () => _pickAndAttach(sheetContext, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.observationMediaTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showSourcePicker(context),
        child: const Icon(Icons.add_a_photo_outlined),
      ),
      body: BlocConsumer<ObservationMediaCubit, ObservationMediaState>(
        bloc: getIt<ObservationMediaCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, state) {
          final media = state.whenOrNull(
            loaded: (media) => media,
            attaching: (media) => media,
          );
          final isAttaching = state is ObservationMediaAttaching;

          if (media == null && state is! ObservationMediaFailureState) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              if (isAttaching) const LinearProgressIndicator(),
              Expanded(
                child: (media == null || media.isEmpty)
                    ? Center(child: Text(context.l10n.observationMediaEmpty))
                    : GridView.builder(
                        padding: const EdgeInsets.all(8),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                        itemCount: media.length,
                        itemBuilder: (context, index) {
                          final asset = media[index];
                          return asset.downloadUrl != null
                              ? Image.network(
                                  asset.downloadUrl!,
                                  fit: BoxFit.cover,
                                )
                              : const ColoredBox(
                                  color: Colors.black12,
                                  child: Icon(Icons.hourglass_empty),
                                );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
