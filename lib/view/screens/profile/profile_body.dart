import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../../../model/user_model.dart';
import '../../../view_model/profile_images_provider.dart';
import '../../widgets/image_picker_options.dart';
import '../favorites/favorite_view.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  final user = FirebaseAuth.instance.currentUser;
  File? imageFile;
  String? selectedAsset;
  String imageType = "";

  void handleFileImage(File file) {
    setState(() {
      imageFile = file;
      imageType = "file";
    });

    final provider = context.read<ProfileProvider>();
    provider.uploadProfileImage(file).then((_) {
    });
  }

  void handleAssetImage(String asset) {
    setState(() {
      selectedAsset = asset;
      imageType = "asset";
    });

    FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .update({
      "imageUrl": asset,
    });
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Center(child: Text("No user found"));
    }
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .snapshots(),

      builder: (context, snapshot) {
        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Center(child: CircularProgressIndicator());
        }
        final userModel = UserModel.fromJson(
          snapshot.data!.data() as Map<String, dynamic>
        );

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Card(
              color: Colors.blueAccent,
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey.shade200,

                          backgroundImage: userModel.imageUrl.isNotEmpty &&
                              userModel.imageUrl.startsWith("http")
                              ? NetworkImage(userModel.imageUrl)
                              : userModel.imageUrl.startsWith("assets/")
                              ? AssetImage(userModel.imageUrl)
                              : null,
                          child: userModel.imageUrl.isEmpty
                              ? const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.grey,
                          )
                              : null,
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 16,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                                size: 22,
                              ),
                              onPressed: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (_) {
                                    return ImagePickerOptions(
                                      onImagePicked: (file) {
                                        Navigator.pop(context);
                                        handleFileImage(file);
                                      },
                                      onAssetSelected: (asset) {
                                        Navigator.pop(context);
                                        handleAssetImage(asset);
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    Text(
                      userModel.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),
                    const Divider(),

                    ListTileProfile(
                      title: userModel.email,
                      icon: Icons.email,
                    ),
                    ListTileProfile(
                      title: userModel.name,
                      icon: Icons.person,
                    ),
                    ListTileProfile(
                      title: userModel.phone,
                      icon: Icons.phone,
                    ),
                    ListTileProfile(
                      title: userModel.age.toString(),
                      icon: Icons.cake,
                    ),
                    ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.red),
                      title: const Text("My Favorites",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white) ,),
                      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 20,weight: 30,),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FavoriteView(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    Consumer<ProfileProvider>(
                      builder: (context, provider, child) {

                        if (provider.isLoading) {
                          return const CircularProgressIndicator();
                        }
                        return const SizedBox();
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ListTileProfile extends StatelessWidget {
  const ListTileProfile({
    super.key,
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.lightBlueAccent,
        size: 28,
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}