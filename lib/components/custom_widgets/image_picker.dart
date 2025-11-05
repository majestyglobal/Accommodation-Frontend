import 'dart:io' show File;
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:accomodation_admin/components/style_and_decorators/custom_colors.dart';
import 'package:accomodation_admin/components/utils/text_widgets.dart';
import 'package:image_picker/image_picker.dart';

void showImagePickPopup(
  BuildContext context,
  ValueChanged<dynamic> onImagePicked, // File (mobile) or Uint8List (web)
  String? message,
) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.all(12),
      child: Container(
        width: 350,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CustomColor.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextWidget(
              text: "Choose Image",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textColor: Colors.black,
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              TextWidget(
                text: message,
                style: const TextStyle(fontSize: 13),
                textColor: Colors.grey[700],
              ),
            ],
            const SizedBox(height: 20),

            // Take Picture
            _optionButton(
              icon: Icons.camera_alt_outlined,
              label: "Take a picture",
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(context, ImageSource.camera, onImagePicked);
              },
            ),
            const SizedBox(height: 12),

            // Gallery
            _optionButton(
              icon: Icons.photo_outlined,
              label: "Choose from gallery",
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(context, ImageSource.gallery, onImagePicked);
              },
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _optionButton({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      height: 45,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade400, Colors.blue.shade600],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

Future<void> _pickImage(
  BuildContext context,
  ImageSource source,
  ValueChanged<dynamic> onImagePicked,
) async {
  final picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(source: source);

  if (pickedFile == null) return;

  if (kIsWeb) {
    // Web: use bytes
    final bytes = await pickedFile.readAsBytes();
    onImagePicked(bytes);
  } else {
    // Mobile: use File + cropper
    final cropped = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
        ),
        IOSUiSettings(title: 'Crop Image'),
      ],
    );

    if (cropped != null) {
      onImagePicked(File(cropped.path));
    }
  }
}
