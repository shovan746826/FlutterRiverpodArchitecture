import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../config/color_config.dart';

class CommonImagePicker {
  const CommonImagePicker._();

  /// Lets the user pick and crop a photo. Returns null if they cancel at any
  /// step.
  static Future<File?> showImagePicker(
    BuildContext context, {
    CropAspectRatio? aspectRatio,
  }) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Row(
            children: [
              _sourceButton(
                context,
                ImageSource.camera,
                Icons.photo_camera_rounded,
                'Camera',
              ),
              _sourceButton(
                context,
                ImageSource.gallery,
                Icons.photo_library_rounded,
                'Gallery',
              ),
            ],
          ),
        ),
      ),
    );
    if (source == null) return null;
    return pickImage(source, aspectRatio: aspectRatio);
  }

  static Widget _sourceButton(
    BuildContext context,
    ImageSource source,
    IconData icon,
    String label,
  ) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.pop(context, source),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 65, color: ColorConfig.primaryColor),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: ColorConfig.textColorPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<File?> pickImage(
    ImageSource source, {
    CropAspectRatio? aspectRatio,
  }) async {
    try {
      final picked = await ImagePicker().pickImage(source: source);
      if (picked == null) return null;
      return await cropImage(File(picked.path), aspectRatio: aspectRatio);
    } on PlatformException catch (e) {
      debugPrint('Could not pick an image: ${e.code} ${e.message}');
      return null;
    }
  }

  static Future<File?> cropImage(
    File file, {
    CropAspectRatio? aspectRatio,
  }) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      aspectRatio: aspectRatio,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          toolbarColor: ColorConfig.primaryColor,
          toolbarWidgetColor: ColorConfig.whiteColor,
          lockAspectRatio: aspectRatio != null,
        ),
        IOSUiSettings(
          title: 'Cropper',
          aspectRatioLockEnabled: aspectRatio != null,
        ),
      ],
    );
    return cropped == null ? null : File(cropped.path);
  }

  /// Applies the EXIF rotation to the pixels and saves the file as a JPEG.
  static Future<File> correctImageOrientation(File file) async {
    final corrected = await compute(_bakeOrientation, await file.readAsBytes());
    if (corrected == null) return file;
    return file.writeAsBytes(corrected);
  }

  static Uint8List? _bakeOrientation(Uint8List bytes) {
    final image = img.decodeImage(bytes);
    return image == null ? null : img.encodeJpg(img.bakeOrientation(image));
  }
}
