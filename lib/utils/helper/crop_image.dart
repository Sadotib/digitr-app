import 'package:image_cropper/image_cropper.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<File?> cropImage(XFile pickedFile) async {
  CroppedFile? croppedFile = await ImageCropper().cropImage(
    sourcePath: pickedFile.path,

    uiSettings: [
      AndroidUiSettings(
        showCropGrid: false,
        hideBottomControls: true,
        statusBarLight: false,
        cropStyle: CropStyle.rectangle,
        toolbarTitle: 'Crop Image',
        toolbarColor: Colors.black,
        toolbarWidgetColor: Colors.white,
        initAspectRatio: CropAspectRatioPreset.square,
        lockAspectRatio: true,
        aspectRatioPresets: [CropAspectRatioPreset.square],
      ),
      IOSUiSettings(
        title: 'Crop Image',
        aspectRatioLockEnabled: true,
        cropStyle: CropStyle.rectangle,
        doneButtonTitle: "Save",
        cancelButtonTitle: "Cancel",
        aspectRatioPresets: [CropAspectRatioPreset.square],
      ),
    ],
  );

  if (croppedFile != null) {
    return File(croppedFile.path);
  }
  return null;
}
