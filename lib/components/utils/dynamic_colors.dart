import 'dart:io';

import 'package:flutter/material.dart';

extension ThemeUtils on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color dynamicColor({required Color light, required Color dark}) {
    return isDarkMode ? dark : light;
  }
  /// Return gradient based on theme
  Gradient dynamicGradient({
    required Gradient light,
    required Gradient dark,
  }) {
    return isDarkMode ? dark : light;
  }
}

// extension SizeScaler on num {
//   double get sdp => DeviceSize.scale(toDouble());
// }

// extension ImagePickerExt on ImagePicker {
//   Future<XFile?> pickImageFromGallery() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//     return image;
//   }

//   Future<XFile?> pickImageFromCamers() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.camera);
//     return image;
  // }
// }