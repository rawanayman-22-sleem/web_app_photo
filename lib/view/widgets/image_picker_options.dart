import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/permission_helper.dart';
import '../../l10n/app_localizations.dart';

class ImagePickerOptions extends StatefulWidget {
  final Function(File file) onImagePicked;
  final Function(String assetPath) onAssetSelected;

  const ImagePickerOptions({
    super.key,
    required this.onImagePicked,
    required this.onAssetSelected,
  });

  @override
  State<ImagePickerOptions> createState() => _ImagePickerOptionsState();
}

class _ImagePickerOptionsState extends State<ImagePickerOptions> {

  final ImagePicker picker = ImagePicker();
  int selectedIndex = -1;

  final List<String> avatars = [
    "assets/avatars/avatar1.jpg",
    "assets/avatars/avatar2.jpg",
    "assets/avatars/avatar3.jpg",
    "assets/avatars/avatar4.jpg",
    "assets/avatars/avatar5.jpg",
    "assets/avatars/avatar6.jpg",
    "assets/avatars/avatar7.jpg",
  ];

  Future<void> pickFromGallery() async {
    final allowed = await PermissionService.galleryPermission();

    if (!allowed) return;
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (picked != null) {
      widget.onImagePicked(File(picked.path));
    }
  }

  Future<void> pickFromCamera() async {
    final allowed = await PermissionService.cameraPermission();

    if (!allowed) return;
    final picked = await picker.pickImage(
      source: ImageSource.camera,
    );
    if (picked != null) {
      widget.onImagePicked(File(picked.path));
    }
  }

  void selectAvatar(int index) async {
    setState(() {
      selectedIndex = index;
    });
    await Future.delayed(
      const Duration(milliseconds: 10),
    );
    widget.onAssetSelected(
      avatars[index],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text( AppLocalizations.of(context)!.chooseProPic,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: avatars.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 1,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () => selectAvatar(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Colors.blue
                        : Colors.transparent,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                    )
                  ],
                ),
                child: CircleAvatar(
                  backgroundImage: AssetImage(avatars[index]),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 25),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: pickFromGallery,
                icon: const Icon(Icons.photo_library_rounded),
                label: Text( AppLocalizations.of(context)!.gallery,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                    //const Text("Gallery"),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                  ),
                  side: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton.icon(
                onPressed: pickFromCamera,
                icon: const Icon(Icons.camera_alt),
                label:  Text( AppLocalizations.of(context)!.camera,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  //const Text("Camera"),
                style: ElevatedButton.styleFrom(
                  padding:
                  const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}